class WahooController < ApplicationController
  layout "dashboard"

  # GET /wahoo
  def show
    @connected = Current.user.wahoo_access_token.present?
    return unless @connected

    client      = WahooClientFor.call(Current.user)
    @wahoo_user = client.user.get
    @workouts   = client.workouts.list(limit: 15)
  rescue Wahoo::Error => e
    # Token revocat din aplicația Wahoo, API picat etc. — rămânem pe pagină.
    @wahoo_error = e.message
  end

  # GET /wahoo/connect  -> trimite userul la Wahoo pentru autorizare
  def connect
    session[:wahoo_state] = SecureRandom.hex(16)

    url = Wahoo::OAuth.authorize_url(
      scope: "user_read user_write workouts_read workouts_write offline_data",
      state: session[:wahoo_state]
    )

    redirect_to url, allow_other_host: true
  end

  # GET /wahoo/callback  -> Wahoo ne întoarce aici cu ?code=...
  def callback
    if params[:error].present?
      return redirect_to wahoo_path, alert: "Conectarea Wahoo a fost anulată."
    end

    if params[:state].blank? || params[:state] != session.delete(:wahoo_state)
      return redirect_to wahoo_path, alert: "Sesiune Wahoo invalidă. Mai încearcă o dată."
    end

    tokens = Wahoo::OAuth.exchange_code(params[:code])

    # Luăm id-ul userului Wahoo ca să putem lega webhook-urile mai târziu.
    wu = Wahoo::Client.new(access_token: tokens.access_token).user.get

    Current.user.update!(
      wahoo_user_id:          wu.id,
      wahoo_access_token:     tokens.access_token,
      wahoo_refresh_token:    tokens.refresh_token,
      wahoo_token_expires_at: Time.at(tokens.created_at.to_i + tokens.expires_in.to_i)
    )

    redirect_to wahoo_path, notice: "Contul Wahoo a fost conectat."
  rescue Wahoo::Error => e
    redirect_to wahoo_path, alert: "Eroare Wahoo: #{e.message}"
  end

  # DELETE /wahoo/disconnect
  def disconnect
    begin
      WahooClientFor.call(Current.user).deauthorize
    rescue Wahoo::Error, WahooClientFor::NotConnected
      # Chiar dacă revoke-ul pe partea Wahoo eșuează, curățăm local.
    end

    Current.user.update!(
      wahoo_user_id:          nil,
      wahoo_access_token:     nil,
      wahoo_refresh_token:    nil,
      wahoo_token_expires_at: nil
    )

    redirect_to wahoo_path, notice: "Contul Wahoo a fost deconectat."
  end

  # PATCH /wahoo/profile  -> butonul "Actualizează profilul Wahoo"
  def update
    WahooClientFor.call(Current.user).user.update(**wahoo_profile_params)

    redirect_to wahoo_path, notice: "Profilul Wahoo a fost actualizat."
  rescue Wahoo::Error => e
    redirect_to wahoo_path, alert: "Nu am putut actualiza profilul: #{e.message}"
  end

  private

  def wahoo_profile_params
    params
      .require(:wahoo)
      .permit(:first, :last, :weight, :height, :birth, :gender)
      .to_h
      .symbolize_keys
      .reject { |_, v| v.blank? }
  end
end

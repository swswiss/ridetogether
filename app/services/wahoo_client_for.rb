class WahooClientFor
  class NotConnected < StandardError; end

  def self.call(user)
    new(user).client
  end

  def initialize(user)
    @user = user
  end

  def client
    unless @user.wahoo_access_token.present?
      raise NotConnected, "Userul ##{@user.id} nu are cont Wahoo conectat"
    end

    refresh_if_expired!
    Wahoo::Client.new(access_token: @user.wahoo_access_token)
  end

  private

  def refresh_if_expired!
    return unless token_expired?

    tokens = Wahoo::OAuth.refresh(@user.wahoo_refresh_token)

    @user.update!(
      wahoo_access_token:     tokens.access_token,
      wahoo_refresh_token:    tokens.refresh_token,
      wahoo_token_expires_at: Time.at(tokens.created_at.to_i + tokens.expires_in.to_i)
    )
  end

  def token_expired?
    return true if @user.wahoo_token_expires_at.nil?

    @user.wahoo_token_expires_at <= Time.current + 1.minute
  end
end

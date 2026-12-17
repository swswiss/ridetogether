Wahoo.configure do |c|
  c.client_id     = Rails.application.credentials.dig(:wahoo, :client_id)
  c.client_secret = Rails.application.credentials.dig(:wahoo, :client_secret)

  c.redirect_uri =
    if Rails.env.production?
      "https://ridetogether.ro/wahoo/callback"
    else
      ENV.fetch("WAHOO_REDIRECT_URI", "https://1885-2a02-2f08-7403-bd00-950b-8e15-fdb6-7014.ngrok-free.app/wahoo/callback")
    end

  c.max_retries = 3
end

module JwtHelper
  SECRET = Rails.application.credentials.jwt_secret

  def self.encode(payload)
    payload[:exp] = 30.minutes.from_now.to_i
    JWT.encode(payload, SECRET, "HS256")
  end

  def self.decode(token)
    JWT.decode(token, SECRET, true, algorithm: "HS256")[0]
  rescue JWT::DecodeError
    nil
  end
end

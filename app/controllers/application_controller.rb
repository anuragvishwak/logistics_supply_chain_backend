class ApplicationController < ActionController::API
  def current_user
    header = request.headers["Authorization"]
    token = header.split(" ").last

    begin
      decoded = JWT.decode(token, Rails.application.secret_key_base)[0]
      user_id = decoded["user_id"]
 @current_user ||= User.find(user_id)
      rescue JWT::DecodeError
        nil
    end
  end
end

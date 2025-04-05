class ApplicationController < ActionController::API

    def current_user
      
      token = request.headers['Authorization']&.split(' ')&.last
      decoded_token = JWT.decode(token, Rails.application.credentials.secret_key_base, true, { algorithm: 'HS256' })
      user_id = decoded_token[0]['user_id']
      @current_user ||= User.find(user_id)
    rescue JWT::DecodeError
      nil
    end
  
    
    def authenticate_user!
      render json: { error: 'Unauthorized' }, status: :unauthorized unless current_user
    end
  end
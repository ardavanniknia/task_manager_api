class ProtectedResourcesController < ApplicationController
  before_action :authenticate_request

  def show
    render json: { message: "This is a protected resource" }, status: :ok
  end

  private

  def authenticate_request
    header = request.headers['Authorization']
    if header && header.split(' ').last
      token = header.split(' ').last
      begin
        decoded = JWT.decode(token, Rails.application.credentials.secret_key_base)
        @current_user = User.find(decoded[0]['user_id'])
      rescue JWT::DecodeError
        render json: { error: "Invalid token" }, status: :unauthorized
      end
    else
      render json: { error: "Token missing" }, status: :unauthorized
    end
  end
end
class UsersController < ApplicationController
    # Existing code...
  
    # POST /users/login
    def login
      user = User.find_by(email: params[:email])
  
      if user && user.authenticate(params[:password])
        # Replace this with JWT token generation
        token = generate_token(user)
        render json: { message: "Login successful", token: token }, status: :ok
      else
        render json: { error: "Invalid email or password" }, status: :unauthorized
      end
    end
  
    private
  
    def generate_token(user)
      # Token generation logic with Rails credentials
      JWT.encode({ user_id: user.id, exp: 24.hours.from_now.to_i }, Rails.application.credentials.secret_key_base)
    end
  end
class Api::V1::AuthenticationController < ApplicationController
  skip_before_action :authenticate_request, only: [:login, :register]
  
  def register
    user = User.new(user_params)
    
    if user.save
      token = generate_token(user.id)
      render json: {
        user: user_serializer(user),
        token: token
      }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def login
    user = User.find_by(email: params[:email]&.downcase)
    
    if user && user.authenticate(params[:password])
      token = generate_token(user.id)
      render json: {
        user: user_serializer(user),
        token: token
      }, status: :ok
    else
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end
  
  def me
    render json: { user: user_serializer(current_user) }, status: :ok
  end
  
  private
  
  def user_params
    params.require(:user).permit(:email, :password, :name)
  end
  
  def generate_token(user_id)
    secret_key = Rails.application.credentials.secret_key_base || Rails.application.secret_key_base || 'development_secret_key_change_in_production'
    JWT.encode({ user_id: user_id, exp: 30.days.from_now.to_i }, secret_key, 'HS256')
  end
  
  def user_serializer(user)
    {
      id: user.id,
      email: user.email,
      name: user.name,
      created_at: user.created_at
    }
  end
end


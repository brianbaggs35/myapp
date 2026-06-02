class Api::AuthController < ApplicationController
  skip_before_action :verify_authenticity_token

  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      render json: { success: true, user: { email: user.email } }
    else
      render json: { success: false }, status: :unauthorized
    end
  end

  def logout
    session[:user_id] = nil
    render json: { success: true }
  end

  def me
    user = User.find_by(id: session[:user_id])

    if user
      render json: { user: { email: user.email } }
    else
      render json: { user: nil }, status: :unauthorized
    end
  end
end

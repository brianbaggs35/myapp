class Api::AuthController < ApplicationController
  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      render json: { success: true }
    else
      render json: { error: 'Invalid credentials' }, status: 401
    end
  end

  def logout
    session[:user_id] = nil
    render json: { success: true }
  end

  def me
    user = User.find_by(id: session[:user_id])

    if user
      render json: { email: user.email }
    else
      render json: { error: 'not logged in' }, status: 401
    end
  end
end

class Api::V1::SessionsController < ApplicationController
  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = JWT.encode({ user_id: user.id }, Rails.application.secret_key_base)
      render json: { jwt: token, user: user.as_json(only: [:id, :name, :email]) }, status: :created
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end
end

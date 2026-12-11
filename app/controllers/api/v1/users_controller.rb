class Api::V1::UsersController < ApplicationController
  before_action :authorize_request, only: [:me]

  def create
    user = User.new(user_params)
    if user.save
      render json: { message: "User created successfully" }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def me
    render json: current_user.as_json(only: [:id, :name, :email])
  end

  private

  def user_params
    params.permit(:name, :email, :password, :password_confirmation)
  end
end

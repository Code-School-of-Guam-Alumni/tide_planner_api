class Api::V1::TasksController < ApplicationController
  before_action :authorize_request
  before_action :set_task, only: [:show, :update, :destroy]

  def index
    render json: current_user.tasks.order(:due_on, :id)
  end

  def show
    render json: @task
  end

  def create
    task = current_user.tasks.new(task_params)
    if task.save
      render json: task, status: :created
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @task.update(task_params)
      render json: @task
    else
      render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    head :no_content
  end

  private

  # Only look inside the signed-in user's own tasks.
  def set_task
    @task = current_user.tasks.find_by(id: params[:id])
    render json: { errors: "Task not found" }, status: :not_found unless @task
  end

  def task_params
    params.permit(:title, :due_on, :done)
  end
end

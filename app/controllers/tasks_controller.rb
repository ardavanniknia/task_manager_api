class TasksController < ApplicationController
  before_action :authenticate_user!  # Only logged-in users can access tasks

  # POST /tasks
  def create
    task = current_user.tasks.new(task_params)  # Create a new task for the current user

    if task.save
      render json: task, status: :created
    else
      render json: { error: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # GET /tasks
  def index
    tasks = current_user.tasks  # Filter tasks for the current user
    render json: tasks
  end

  # GET /tasks/:id
  def show
    task = find_task
    render json: task
  end

  # PUT /tasks/:id
  def update
    task = find_task

    if task.update(task_params)
      render json: task
    else
      render json: { error: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /tasks/:id
  def destroy
    task = find_task
    task.destroy
    head :no_content  # Delete task and return a successful status code
  end

  private

  def task_params
    params.require(:task).permit(:title, :description, :status)
  end

  def find_task
    task = current_user.tasks.find_by(id: params[:id])  # Find the task by id for the current user
    render json: { error: "Task not found" }, status: :not_found unless task
    task
  end

  def authenticate_user!
    token = request.headers['Authorization']&.split(' ')&.last
    begin
      decoded_token = JWT.decode(token, Rails.application.credentials.secret_key_base, true, { algorithm: 'HS256' })
      @current_user = User.find(decoded_token[0]["user_id"])
    rescue JWT::DecodeError => e
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end
end
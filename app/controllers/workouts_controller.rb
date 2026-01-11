class WorkoutsController < ApplicationController
  before_action :require_login
  
  def index
    @workouts = current_user.workouts.order(date: :desc, created_at: :desc).includes(:exercise)
    @workouts = @workouts.where(date: params[:date]) if params[:date].present?
  end

  def new
    @workout = Workout.new
    @workout.date = params[:date] || Date.today
    @exercises = Exercise.all.order(name: :asc)
  end

  def create
    @workout = current_user.workouts.build(workout_params)
    if @workout.save
      redirect_to workouts_path(date: @workout.date), notice: "Workout logged successfully"
    else
      @exercises = Exercise.all.order(name: :asc)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @workout = current_user.workouts.find(params[:id])
    @exercises = Exercise.all.order(name: :asc)
  end

  def update
    @workout = current_user.workouts.find(params[:id])
    if @workout.update(workout_params)
      redirect_to workouts_path(date: @workout.date), notice: "Workout updated successfully"
    else
      @exercises = Exercise.all.order(name: :asc)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @workout = current_user.workouts.find(params[:id])
    @workout.destroy
    redirect_to workouts_path, notice: "Workout deleted successfully"
  end
  
  private
  
  def workout_params
    params.require(:workout).permit(:exercise_id, :duration, :date)
  end
end

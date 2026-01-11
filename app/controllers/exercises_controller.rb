class ExercisesController < ApplicationController
  before_action :require_login
  
  def index
    @exercises = Exercise.all.order(name: :asc)
    @exercises = @exercises.where(category: params[:category]) if params[:category].present?
    @exercises = @exercises.where("name LIKE ?", "%#{params[:search]}%") if params[:search].present?
  end

  def show
    @exercise = Exercise.find(params[:id])
  end

  def new
    @exercise = Exercise.new
  end

  def create
    @exercise = Exercise.new(exercise_params)
    if @exercise.save
      redirect_to @exercise, notice: "Exercise created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @exercise = Exercise.find(params[:id])
  end

  def update
    @exercise = Exercise.find(params[:id])
    if @exercise.update(exercise_params)
      redirect_to @exercise, notice: "Exercise updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @exercise = Exercise.find(params[:id])
    @exercise.destroy
    redirect_to exercises_path, notice: "Exercise deleted successfully"
  end
  
  private
  
  def exercise_params
    params.require(:exercise).permit(:name, :calories_burned, :duration, :category)
  end
end

class MealsController < ApplicationController
  before_action :require_login
  
  def index
    @meals = current_user.meals.order(date: :desc, created_at: :desc).includes(:food)
    @meals = @meals.where(date: params[:date]) if params[:date].present?
  end

  def new
    @meal = Meal.new
    @meal.date = params[:date] || Date.today
    @foods = Food.all.order(name: :asc)
  end

  def create
    @meal = current_user.meals.build(meal_params)
    if @meal.save
      redirect_to meals_path(date: @meal.date), notice: "Meal added successfully"
    else
      @foods = Food.all.order(name: :asc)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @meal = current_user.meals.find(params[:id])
    @foods = Food.all.order(name: :asc)
  end

  def update
    @meal = current_user.meals.find(params[:id])
    if @meal.update(meal_params)
      redirect_to meals_path(date: @meal.date), notice: "Meal updated successfully"
    else
      @foods = Food.all.order(name: :asc)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @meal = current_user.meals.find(params[:id])
    @meal.destroy
    redirect_to meals_path, notice: "Meal deleted successfully"
  end
  
  private
  
  def meal_params
    params.require(:meal).permit(:food_id, :quantity, :meal_type, :date)
  end
end

class DashboardController < ApplicationController
  before_action :require_login
  
  def index
    @user = current_user
    @today = Date.today
    
    # Today's meals
    @today_meals = @user.meals.where(date: @today).includes(:food)
    
    # Today's workouts
    @today_workouts = @user.workouts.where(date: @today).includes(:exercise)
    
    # Calculate totals
    @total_calories = @today_meals.sum { |meal| meal.total_calories }
    @total_protein = @today_meals.sum { |meal| meal.total_protein }
    @total_fat = @today_meals.sum { |meal| meal.total_fat }
    @total_carbs = @today_meals.sum { |meal| meal.total_carbs }
    @calories_burned = @today_workouts.sum { |workout| workout.total_calories_burned }
    
    # Recent meals and workouts
    @recent_meals = @user.meals.order(date: :desc, created_at: :desc).limit(5).includes(:food)
    @recent_workouts = @user.workouts.order(date: :desc, created_at: :desc).limit(5).includes(:exercise)
  end
end

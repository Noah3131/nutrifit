class FoodsController < ApplicationController
  before_action :require_login
  
  def index
    @foods = Food.all.order(name: :asc)
    @foods = @foods.where("name LIKE ?", "%#{params[:search]}%") if params[:search].present?
  end

  def show
    @food = Food.find(params[:id])
  end

  def new
    @food = Food.new
  end

  def create
    @food = Food.new(food_params)
    if @food.save
      redirect_to @food, notice: "Food created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @food = Food.find(params[:id])
  end

  def update
    @food = Food.find(params[:id])
    if @food.update(food_params)
      redirect_to @food, notice: "Food updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @food = Food.find(params[:id])
    @food.destroy
    redirect_to foods_path, notice: "Food deleted successfully"
  end
  
  private
  
  def food_params
    params.require(:food).permit(:name, :calories, :protein, :fat, :carbs, :fiber)
  end
end

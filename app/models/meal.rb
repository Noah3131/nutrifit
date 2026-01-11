class Meal < ApplicationRecord
  belongs_to :user
  belongs_to :food
  
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :meal_type, presence: true, inclusion: { in: %w[breakfast lunch dinner snack] }
  validates :date, presence: true
  
  def total_calories
    (food.calories * quantity / 100).round(2)
  end
  
  def total_protein
    (food.protein * quantity / 100).round(2)
  end
  
  def total_fat
    (food.fat * quantity / 100).round(2)
  end
  
  def total_carbs
    (food.carbs * quantity / 100).round(2)
  end
end

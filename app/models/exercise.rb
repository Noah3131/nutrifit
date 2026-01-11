class Exercise < ApplicationRecord
  has_many :workouts, dependent: :destroy
  
  validates :name, presence: true
  validates :calories_burned, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :duration, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true, inclusion: { in: %w[cardio strength flexibility balance] }
end

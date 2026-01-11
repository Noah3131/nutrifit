class Workout < ApplicationRecord
  belongs_to :user
  belongs_to :exercise
  
  validates :duration, presence: true, numericality: { greater_than: 0 }
  validates :date, presence: true
  
  def total_calories_burned
    (exercise.calories_burned * duration / exercise.duration).round(2)
  end
end

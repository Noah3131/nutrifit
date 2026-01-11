class User < ApplicationRecord
  has_secure_password
  
  has_many :meals, dependent: :destroy
  has_many :workouts, dependent: :destroy
  
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end

class CreateMeals < ActiveRecord::Migration[8.1]
  def change
    create_table :meals do |t|
      t.references :user, null: false, foreign_key: true
      t.references :food, null: false, foreign_key: true
      t.decimal :quantity
      t.string :meal_type
      t.date :date

      t.timestamps
    end
  end
end

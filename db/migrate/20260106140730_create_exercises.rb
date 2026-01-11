class CreateExercises < ActiveRecord::Migration[8.1]
  def change
    create_table :exercises do |t|
      t.string :name
      t.integer :calories_burned
      t.integer :duration
      t.string :category

      t.timestamps
    end
  end
end

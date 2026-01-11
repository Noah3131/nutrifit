class CreateFoods < ActiveRecord::Migration[8.1]
  def change
    create_table :foods do |t|
      t.string :name
      t.integer :calories
      t.decimal :protein
      t.decimal :fat
      t.decimal :carbs
      t.decimal :fiber

      t.timestamps
    end
  end
end

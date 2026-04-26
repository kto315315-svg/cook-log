class CreateRecipes < ActiveRecord::Migration[8.1]
  def change
    create_table :recipes do |t|
      t.string  :name,        null: false
      t.text    :memo
      t.text    :salt_note
      t.text    :heat_note
      t.text    :tips
      t.integer :ease_rating
      t.integer :taste_rating
      t.boolean :favorited,   null: false, default: false

      t.timestamps
    end
  end
end

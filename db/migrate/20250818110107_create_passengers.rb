class CreatePassengers < ActiveRecord::Migration[8.0]
  def change
    create_table :passengers do |t|
      t.text :email, null: false
      t.text :name, null: false

      t.timestamps
    end
  end
end

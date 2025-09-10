class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email, default: "", null: false
      t.string :name
      t.string :city
      t.string :country

      t.timestamps
    end
  end
end

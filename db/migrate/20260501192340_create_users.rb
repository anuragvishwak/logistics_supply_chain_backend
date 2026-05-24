class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :role
      t.string :mobile_number
      t.string :email
      t.string :address
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end

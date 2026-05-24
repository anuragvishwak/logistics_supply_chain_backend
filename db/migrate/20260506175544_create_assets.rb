class CreateAssets < ActiveRecord::Migration[8.1]
  def change
    create_table :assets do |t|
      t.string :category
      t.string :sub_category
      t.string :asset_name
      t.string :asset_code

      t.timestamps
    end
  end
end

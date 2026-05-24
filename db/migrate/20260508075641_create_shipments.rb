class CreateShipments < ActiveRecord::Migration[8.1]
  def change
    create_table :shipments do |t|
      t.string :shipment_type
      t.float :total_loaded_weight
      t.references :organization, null: false, foreign_key: true
      t.references :order, null: false, foreign_key: true
      t.references :fleet, null: false, foreign_key: true
      t.jsonb :checkpoints

      t.timestamps
    end
  end
end

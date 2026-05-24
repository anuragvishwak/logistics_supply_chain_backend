class CreateFleets < ActiveRecord::Migration[8.1]
  def change
    create_table :fleets do |t|
      t.string :license_plate_number
      t.string :vehicle_model
      t.string :vehicle_type
      t.string :operational_role
      t.string :warehouse_hub
      t.string :weight_capacity
      t.string :insurance_expiry_date
      t.string :pollution_under_control

      t.timestamps
    end
  end
end

class CreateOrganizations < ActiveRecord::Migration[8.1]
  def change
    create_table :organizations do |t|
      t.string :entity_name
      t.string :tax_identification
      t.string :location
      t.string :operational_capacity
      t.string :currency_preference

      t.timestamps
    end
  end
end

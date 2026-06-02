class AddFieldsToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :pickup_city, :string
    add_column :orders, :pickup_state, :string
    add_column :orders, :pickup_country, :string
    add_column :orders, :pickup_pincode, :string
    add_column :orders, :delivery_city, :string
    add_column :orders, :delivery_state, :string
    add_column :orders, :delivery_country, :string
    add_column :orders, :delivery_pincode, :string
  end
end

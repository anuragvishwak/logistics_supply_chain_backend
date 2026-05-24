class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :client_name
      t.string :order_date
      t.string :priority
      t.string :product_category
      t.string :quantity
      t.string :total_weight
      t.string :item_description
      t.string :pickup_address
      t.string :delivery_address
      t.string :distance
      t.string :service_type
      t.string :order_value
      t.string :payment_term

      t.timestamps
    end
  end
end

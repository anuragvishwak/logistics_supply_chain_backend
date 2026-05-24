class TotalLoadedWeight < ActiveRecord::Migration[8.1]
  def change
    change_column :shipments, :total_loaded_weight, :string
  end
end

class AssignDriverToFleet < ActiveRecord::Migration[8.1]
  def change
    add_column :fleets, :assigned_driver, :string
  end
end

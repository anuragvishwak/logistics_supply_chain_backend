class AddOrgIdToFleet < ActiveRecord::Migration[8.1]
  def change
    add_column :fleets, :organization_id, :string
  end
end

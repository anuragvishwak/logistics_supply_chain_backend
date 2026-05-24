class OrgIdToAsset < ActiveRecord::Migration[8.1]
  def change
    add_column :assets, :organization_id, :string
  end
end

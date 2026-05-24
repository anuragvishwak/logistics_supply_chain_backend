class AddSystemStatusToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :system_status, :string
  end
end

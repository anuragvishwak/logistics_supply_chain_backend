class ChangeRoleToIntegerInUsers < ActiveRecord::Migration[8.1]
  def up
    add_column :users, :role_temp, :integer

    execute <<-SQL
      UPDATE users SET role_temp =
        CASE role
          WHEN 'admin' THEN 0
          WHEN 'operation_manager' THEN 1
          WHEN 'inventory_manager' THEN 2
          WHEN 'driver' THEN 3
          ELSE NULL
        END;
    SQL

    remove_column :users, :role

    rename_column :users, :role_temp, :role
  end

  def down
    add_column :users, :role_temp, :string

    execute <<-SQL
      UPDATE users SET role_temp =
        CASE role
          WHEN 0 THEN 'admin'
          WHEN 1 THEN 'operation_manager'
          WHEN 2 THEN 'inventory_manager'
          WHEN 3 THEN 'driver'
          ELSE NULL
        END;
    SQL

    remove_column :users, :role
    rename_column :users, :role_temp, :role
  end
end

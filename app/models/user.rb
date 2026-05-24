class User < ApplicationRecord
  belongs_to :organization
  has_secure_password

   enum :role, {
    admin: 0,
    operation_manager: 1,
    inventory_manager: 2,
    driver: 3
  }
end

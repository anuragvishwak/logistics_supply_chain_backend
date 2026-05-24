class Shipment < ApplicationRecord
  belongs_to :organization
  belongs_to :order
  belongs_to :fleet
end

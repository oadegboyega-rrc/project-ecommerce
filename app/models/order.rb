# app/models/order.rb

class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  # Add this method to allowlist searchable associations for Ransack
  def self.ransackable_associations(auth_object = nil)
    ["order_items", "user"]
  end
  
  # Add this method to allowlist searchable attributes for Ransack (Optional, but good practice)
  def self.ransackable_attributes(auth_object = nil)
    ["address", "city", "created_at", "id", "postal_code", "price", "province", "status", "total", "updated_at", "user_id"]
  end
end
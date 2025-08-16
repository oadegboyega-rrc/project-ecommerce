# app/models/category.rb

class Category < ApplicationRecord
  # Your existing code (associations, validations, etc.)
  has_many :products

  def self.ransackable_associations(auth_object = nil)
    ["products"]
  end

  def self.ransackable_attributes(auth_object = nil)
    ["created_at", "description", "id", "name", "updated_at"]
  end
end
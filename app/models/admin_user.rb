class AdminUser < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, 
         :recoverable, :rememberable, :validatable
  # Add this method to allowlist searchable attributes for Ransack
  def self.ransackable_attributes(auth_object = nil)
    # Be cautious about what you include here.
    # We will exclude the password-related attributes for security.
    ["created_at", "email", "id", "updated_at"] 
  end

  # If you have associations, you'll need this too
  # def self.ransackable_associations(auth_object = nil)
  #   []
  # end
end

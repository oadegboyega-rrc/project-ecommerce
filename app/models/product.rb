

class Product < ApplicationRecord
  belongs_to :category
  has_many_attached :images

  validate :acceptable_images

  def acceptable_images
    return unless images.attached?
    images.each do |image|
      unless image.content_type.in?(%w[image/jpeg image/png image/gif image/webp image/avif image/jpg])
        errors.add(:images, "must be a JPEG, PNG, GIF, WEBP, AVIF, or JPG file")
      end
      if image.byte_size > 5.megabytes
        errors.add(:images, "is too big (max 5MB)")
      end
    end
  end


  def self.ransackable_associations(auth_object = nil)
    ["category"]
  end

  def self.ransackable_attributes(auth_object = nil)
    ["id", "name", "description", "price", "created_at", "updated_at", "category_id"]
  end
end
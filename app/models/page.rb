class Page < ApplicationRecord
    def self.ransackable_attributes(auth_object = nil)
        # This list allows searching by the specified attributes.
        # Exclude any sensitive or unnecessary attributes.
        ["content", "created_at", "id", "slug", "title", "updated_at"]
    end

    # If your model has associations that you want to filter on,
    # you'll also need to define ransackable_associations.
    # def self.ransackable_associations(auth_object = nil)
    #   []
    # end
end

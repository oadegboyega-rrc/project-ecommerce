# Allow Ransack/ActiveAdmin to search ActiveStorage attachments without redefining the model.
Rails.application.config.to_prepare do
  ActiveStorage::Attachment.singleton_class.class_eval do
    def ransackable_attributes(auth_object = nil)
      %w[blob_id created_at id name record_id record_type updated_at]
    end
    def ransackable_associations(auth_object = nil)
      %w[blob record]
    end
  end
end

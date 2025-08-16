# app/admin/products.rb

ActiveAdmin.register Product do

  # This line permits the parameters for your model.
  permit_params :name, :description, :price, :category_id, :on_sale, :is_new, images: []

  # Defines the columns for the product index page.
  index do
    selectable_column
    id_column
    column :name
    column :category
    column :price
    column 'Images' do |product|
      if product.images.attached?
        product.images.map do |img|
          if img.variable?
            image_tag url_for(img.variant(resize_to_limit: [50, 50])), size: '50x50'
          else
            image_tag url_for(img), size: '50x50'
          end
        end.join(' ').html_safe
      end
    end
    actions
  end

  # Defines the form for creating and editing products.
  form do |f|
    f.inputs do
      f.input :name
      f.input :description
      f.input :price
      f.input :category
      f.input :on_sale
      f.input :is_new
      f.input :images, as: :file, input_html: { multiple: true }
    end
    f.actions
  end

  # Defines the display for a single product record.
  show do
    attributes_table do
      row :name
      row :description
      row :price
      row :category
      row 'Images' do |product|
        if product.images.attached?
          product.images.map do |img|
            image_tag url_for(img.variant(resize_to_limit: [150, 150])), size: '150x150' if img.variable?
          end.join(' ').html_safe
        end
      end
    end
  end

  # This block explicitly lists the filters and specifies their types.
  # This resolves the `NoMethodError`.
  filter :name
  filter :category
  filter :price
  # filter :on_sale, as: :boolean  # <-- The crucial fix for the error.
  # filter :is_new, as: :boolean
  filter :created_at
end
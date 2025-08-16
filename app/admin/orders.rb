ActiveAdmin.register Order do
  permit_params :status

  index do
    selectable_column
    id_column
    column :user
    column :total
    column :status
    column :created_at
    actions
  end

  show do
    attributes_table do
      row :id
      row :user
      row :total
      row :status
      row :address
      row :city
      row :province
      row :postal_code
      row :created_at
      row :updated_at
    end
    panel "Order Items" do
      table_for order.order_items do
        column :product
        column :quantity
        column :price
        column("Subtotal") { |item| item.price * item.quantity }
      end
    end
  end

  form do |f|
    f.inputs do
      f.input :status, as: :select, collection: ["pending", "paid", "shipped", "cancelled"]
    end
    f.actions
  end
end

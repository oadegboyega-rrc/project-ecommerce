# app/admin/dashboard.rb

ActiveAdmin.register_page "Dashboard" do
  content title: proc { I18n.t("active_admin.dashboard") } do

    columns do
      column do
        panel "Recent Products" do
          ul do
            Product.last(5).map do |product|
              li link_to(product.name, admin_product_path(product))
            end
          end
        end
      end
    end

  end

  content title: proc { I18n.t("active_admin.dashboard") } do

    columns do
      column do
        panel "Product and Category Stats" do
          table_for Product.all do
            column "Total Products", sortable: false do
              Product.count
            end
            column "Total Categories", sortable: false do
              Category.count
            end
            column "Products On Sale", sortable: false do
              Product.where(on_sale: true).count
            end
          end
        end
      end
    end

  end

  content title: proc { I18n.t("active_admin.dashboard") } do

    columns do
      column do
        panel "Recent Orders" do
          ul do
            Order.order(created_at: :desc).limit(5).map do |order|
              li link_to("Order ##{order.id} from #{order.user.email}", admin_order_path(order))
            end
          end
        end
      end
    end

  end

  
end
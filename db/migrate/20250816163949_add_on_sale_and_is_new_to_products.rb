class AddOnSaleAndIsNewToProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :products, :on_sale, :boolean
    add_column :products, :is_new, :boolean
  end
end

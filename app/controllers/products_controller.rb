class ProductsController < ApplicationController
  def index
    @categories = Category.all
    @products = Product.includes(:category)
    if params[:category_id].present?
      @selected_category = Category.find_by(id: params[:category_id])
      @products = @products.where(category: @selected_category)
    end
    if params[:q].present?
      q = params[:q].downcase
      @products = @products.where("LOWER(name) LIKE ? OR LOWER(description) LIKE ?", "%#{q}%", "%#{q}%")
    end
    if params[:on_sale].present?
      @products = @products.where(on_sale: true)
    end
    if params[:is_new].present?
      @products = @products.where(is_new: true)
    end
    if params[:recently_updated].present?
      @products = @products.where("updated_at >= ?", 1.week.ago)
    end
    @products = @products.order(created_at: :desc).page(params[:page]).per(12)
  end

  def show
    @product = Product.find(params[:id])
end
end

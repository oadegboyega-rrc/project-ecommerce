require 'rails_helper'

RSpec.describe "Carts", type: :request do
  describe "GET /show" do
    it "returns http success" do
      get "/cart/show"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /add_item" do
    it "returns http success" do
      get "/cart/add_item"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /remove_item" do
    it "returns http success" do
      get "/cart/remove_item"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /update_item" do
    it "returns http success" do
      get "/cart/update_item"
      expect(response).to have_http_status(:success)
    end
  end


  describe 'cart session logic' do
    let!(:category) { Category.first || Category.create!(name: 'TestCat') }
    let!(:product) { Product.create!(name: 'Test Product', description: 'A product', price: 10, category: category) }

    it 'adds an item to the cart' do
      get cart_add_item_path(product_id: product.id)
      expect(session[:cart][product.id.to_s]).to eq(1)
    end

    it 'removes an item from the cart' do
      get cart_add_item_path(product_id: product.id)
      get cart_remove_item_path(product_id: product.id)
      expect(session[:cart][product.id.to_s]).to be_nil
    end

    it 'updates item quantity in the cart' do
      get cart_add_item_path(product_id: product.id)
      get cart_update_item_path(product_id: product.id, quantity: 3)
      expect(session[:cart][product.id.to_s]).to eq(3)
    end
  end

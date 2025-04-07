# spec/requests/api/v1/ingredients_spec.rb

require 'rails_helper'

RSpec.describe "Api::V1::Ingredients", type: :request do
  let!(:ingredient) { Ingredient.create(name: "Harina", unit: "kg", quantity: 10.0) }

  describe "GET /api/v1/ingredients" do
    it "returns a list of ingredients" do
      get "/api/v1/ingredients"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to be >= 1
    end
  end

  describe "GET /api/v1/ingredients/:id" do
    it "returns the ingredient" do
      get "/api/v1/ingredients/#{ingredient.id}"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["name"]).to eq("Harina")
    end

    it "returns 404 if ingredient not found" do
      get "/api/v1/ingredients/99999"
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST /api/v1/ingredients" do
    it "creates a new ingredient" do
      post "/api/v1/ingredients", params: {
        ingredient: { name: "Azúcar", unit: "kg", quantity: 5.0 }
      }

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["name"]).to eq("Azúcar")
    end
  end

  describe "PATCH /api/v1/ingredients/:id" do
    it "updates the ingredient" do
      patch "/api/v1/ingredients/#{ingredient.id}", params: {
        ingredient: { quantity: 15.0 }
      }

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["quantity"]).to eq(15.0)
    end

    it "returns 404 if not found" do
      patch "/api/v1/ingredients/99999", params: {
        ingredient: { quantity: 15.0 }
      }

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "DELETE /api/v1/ingredients/:id" do
    it "deletes the ingredient" do
      delete "/api/v1/ingredients/#{ingredient.id}"
      expect(response).to have_http_status(:no_content)
    end
  end

  describe "GET /api/v1/ingredients/:id/check_availability" do
    it "returns true if stock is sufficient" do
      get "/api/v1/ingredients/#{ingredient.id}/check_availability", params: { quantity: 5 }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["available"]).to be true
    end

    it "returns false if stock is insufficient" do
      get "/api/v1/ingredients/#{ingredient.id}/check_availability", params: { quantity: 20 }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["available"]).to be false
    end
  end

  describe "POST /api/v1/ingredients/:id/reduce_stock" do
    it "reduces stock and returns the updated ingredient" do
      post "/api/v1/ingredients/#{ingredient.id}/reduce_stock", params: { quantity: 3 }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["quantity"]).to eq(7.0)
    end

    it "returns error if stock is insufficient" do
      post "/api/v1/ingredients/#{ingredient.id}/reduce_stock", params: { quantity: 100 }
      expect(response).to have_http_status(:unprocessable_entity)
      expect(JSON.parse(response.body)["error"]).to eq("Not enough stock or ingredient not found")
    end
  end
end

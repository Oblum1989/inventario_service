require 'rails_helper'

RSpec.describe "Api::V1::IngredientsController", type: :request do
  let!(:ingredients) { create_list(:ingredient, 3) }
  let(:ingredient) { ingredients.first }

  describe "GET /api/v1/ingredients" do
    it "returns all ingredients" do
      get "/api/v1/ingredients"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(3)
    end
  end

  describe "GET /api/v1/ingredients/:id" do
    it "returns the ingredient" do
      get "/api/v1/ingredients/#{ingredient.id}"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["id"]).to eq(ingredient.id)
    end

    it "returns not found for invalid id" do
      get "/api/v1/ingredients/99999"
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST /api/v1/ingredients" do
    let(:valid_params) do
      { ingredient: { name: "Azúcar", unit: "gramos", quantity: 200.5 } }
    end

    let(:invalid_params) do
      { ingredient: { name: "", unit: "", quantity: nil } }
    end

    it "creates an ingredient" do
      post "/api/v1/ingredients", params: valid_params
      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["name"]).to eq("Azúcar")
    end

    it "returns errors for invalid params" do
      post "/api/v1/ingredients", params: invalid_params
      expect(response).to have_http_status(:unprocessable_entity)
      expect(JSON.parse(response.body)).to have_key("errors")
    end
  end

  describe "PUT /api/v1/ingredients/:id" do
    it "updates the ingredient" do
      put "/api/v1/ingredients/#{ingredient.id}", params: { ingredient: { quantity: 50.0 } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["quantity"]).to eq(50.0)
    end

    it "returns not found for invalid id" do
      put "/api/v1/ingredients/99999", params: { ingredient: { quantity: 100.0 } }
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "DELETE /api/v1/ingredients/:id" do
    it "deletes the ingredient" do
      expect {
        delete "/api/v1/ingredients/#{ingredient.id}"
      }.to change { Ingredient.count }.by(-1)
      expect(response).to have_http_status(:no_content)
    end
  end

  describe "GET /api/v1/ingredients/:id/check_availability" do
    it "returns true if stock is available" do
      get "/api/v1/ingredients/#{ingredient.id}/check_availability", params: { quantity: 1 }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["available"]).to eq(true)
    end

    it "returns false if stock is insufficient" do
      get "/api/v1/ingredients/#{ingredient.id}/check_availability", params: { quantity: 9999 }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["available"]).to eq(false)
    end
  end

  describe "POST /api/v1/ingredients/:id/reduce_stock" do
    it "reduces stock and returns updated ingredient" do
      initial_quantity = ingredient.quantity
      post "/api/v1/ingredients/#{ingredient.id}/reduce_stock", params: { quantity: 1 }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["quantity"]).to eq(initial_quantity.to_f - 1)
    end

    it "returns error if stock is insufficient" do
      post "/api/v1/ingredients/#{ingredient.id}/reduce_stock", params: { quantity: 9999 }
      expect(response).to have_http_status(:unprocessable_entity)
      expect(JSON.parse(response.body)).to have_key("error")
    end
  end
end

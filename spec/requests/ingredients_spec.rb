describe "GET /api/v1/ingredients/:id" do
  it "returns the ingredient" do
    ingredient = create(:ingredient)
    get "/api/v1/ingredients/#{ingredient.id}"
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)["id"]).to eq(ingredient.id)
  end
end

describe "POST /api/v1/ingredients" do
  it "creates a new ingredient" do
    post "/api/v1/ingredients", params: { ingredient: { name: "Sugar", unit: "g", quantity: 100 } }
    expect(response).to have_http_status(:created)
  end
end

describe "PUT /api/v1/ingredients/:id" do
  it "updates an ingredient" do
    ingredient = create(:ingredient)
    put "/api/v1/ingredients/#{ingredient.id}", params: { ingredient: { quantity: 50 } }
    expect(response).to have_http_status(:ok)
  end
end

describe "DELETE /api/v1/ingredients/:id" do
  it "deletes an ingredient" do
    ingredient = create(:ingredient)
    delete "/api/v1/ingredients/#{ingredient.id}"
    expect(response).to have_http_status(:no_content)
  end
end

describe "GET /api/v1/ingredients/:id/check_availability" do
  it "returns availability" do
    ingredient = create(:ingredient, quantity: 10)
    get "/api/v1/ingredients/#{ingredient.id}/check_availability", params: { quantity: 5 }
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)).to eq({ "available" => true })
  end
end

describe "POST /api/v1/ingredients/:id/reduce_stock" do
  it "reduces stock if possible" do
    ingredient = create(:ingredient, quantity: 10)
    post "/api/v1/ingredients/#{ingredient.id}/reduce_stock", params: { quantity: 5 }
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)["quantity"]).to eq("5.0")
  end
end

# spec/integration/api/v1/ingredients_spec.rb

require 'swagger_helper'

RSpec.describe 'API::V1::Ingredients', type: :request do
  path '/api/v1/ingredients' do
    get('list ingredients') do
      tags 'Ingredients'
      produces 'application/json'

      response(200, 'successful') do
        run_test!
      end
    end

    post('create ingredient') do
      tags 'Ingredients'
      consumes 'application/json'
      parameter name: :ingredient, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          unit: { type: :string },
          quantity: { type: :number }
        },
        required: %w[name unit quantity]
      }

      response(201, 'created') do
        let(:ingredient) { { name: 'Azúcar', unit: 'kg', quantity: 5.0 } }
        run_test!
      end

      response(422, 'unprocessable entity') do
        let(:ingredient) { { name: '' } }
        run_test!
      end
    end
  end

  path '/api/v1/ingredients/{id}/check_availability' do
    get('check ingredient availability') do
      tags 'Ingredients'
      produces 'application/json'
      parameter name: :id, in: :path, type: :string
      parameter name: :quantity, in: :query, type: :number

      response(200, 'available') do
        let(:id) { Ingredient.create(name: 'Harina', unit: 'kg', quantity: 10).id }
        let(:quantity) { 5 }
        run_test!
      end
    end
  end

  path '/api/v1/ingredients/{id}/reduce_stock' do
    post('reduce stock of ingredient') do
      tags 'Ingredients'
      consumes 'application/json'
      produces 'application/json'
      parameter name: :id, in: :path, type: :string
      parameter name: :quantity, in: :body, schema: {
        type: :object,
        properties: {
          quantity: { type: :number }
        },
        required: ['quantity']
      }

      response(200, 'stock reduced') do
        let(:id) { Ingredient.create(name: 'Leche', unit: 'L', quantity: 10).id }
        let(:quantity) { { quantity: 2 } }
        run_test!
      end

      response(422, 'not enough stock') do
        let(:id) { Ingredient.create(name: 'Huevos', unit: 'unidad', quantity: 1).id }
        let(:quantity) { { quantity: 5 } }
        run_test!
      end
    end
  end
end

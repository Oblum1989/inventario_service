require 'swagger_helper'

RSpec.describe 'api/v1/ingredients', type: :request do
  path '/api/v1/ingredients' do
    get 'List all ingredients' do
      tags 'Ingredients'
      produces 'application/json'

      response '200', 'ingredients listed' do
        schema type: :array,
               items: {
                 type: :object,
                 properties: {
                   id: { type: :integer },
                   name: { type: :string },
                   unit: { type: :string },
                   quantity: { type: :number }
                 },
                 required: %w[id name unit quantity]
               }

        before do
          create_list(:ingredient, 3)
        end

        run_test!
      end
    end

    post 'Create a new ingredient' do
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

      response '201', 'ingredient created' do
        let(:ingredient) { { name: 'Sugar', unit: 'kg', quantity: 5.0 } }
        run_test!
      end

      response '422', 'invalid request' do
        let(:ingredient) { { name: '' } }
        run_test!
      end
    end
  end

  path '/api/v1/ingredients/{id}' do
    get 'Retrieve an ingredient' do
      tags 'Ingredients'
      produces 'application/json'
      parameter name: :id, in: :path, type: :integer

      response '200', 'ingredient found' do
        let(:id) { Ingredient.create(name: 'Salt', unit: 'g', quantity: 100).id }
        run_test!
      end

      response '404', 'ingredient not found' do
        let(:id) { -1 }
        run_test!
      end
    end
  end
end

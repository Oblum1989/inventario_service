module Api
  module V1
    class IngredientsController < ApplicationController
      before_action :set_service

      def index
        render json: @service.list_all.map(&:to_h)
      end

      def show
        ingredient = @service.find(params[:id])
        ingredient ? render(json: ingredient.to_h) : head(:not_found)
      end

      def create
        ingredient = @service.create(ingredient_params)
        if ingredient.persisted?
          render json: ingredient, status: :created
        else
          render json: { errors: ingredient.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        ingredient = @service.update(params[:id], ingredient_params)
        if ingredient
          render json: ingredient.to_h
        else
          head :not_found
        end
      end

      def destroy
        @service.delete(params[:id])
        head :no_content
      end

      def check_availability
        available = @service.available?(params[:id], params[:quantity].to_f)
        render json: { available: available }
      end

      def reduce_stock
        updated_ingredient = @service.reduce_stock(params[:id], params[:quantity].to_f)
        if updated_ingredient
          render json: updated_ingredient.to_h
        else
          render json: { error: "Not enough stock or ingredient not found" }, status: :unprocessable_entity
        end
      end

      private

      def set_service
        @service = IngredientService.new
      end

      def ingredient_params
        params.require(:ingredient).permit(:name, :unit, :quantity)
      end
    end
  end
end

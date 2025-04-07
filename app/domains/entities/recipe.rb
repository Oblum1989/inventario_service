# app/domains/entities/recipe.rb

module DomainEntities
  class Recipe
    attr_reader :id, :name, :ingredients

    def initialize(id:, name:, ingredients: [])
      @id = id
      @name = name
      @ingredients = ingredients # Array of { ingredient_id, quantity }
    end

    def to_h
      {
        id: id,
        name: name,
        ingredients: ingredients
      }
    end
  end
end

module DomainServices
  class UpdateStock
    def initialize(repository)
      @repository = repository
    end

    def call(ingredient_id, used_quantity)
      ingredient = @repository.find(ingredient_id)
      return nil unless ingredient

      new_quantity = ingredient.quantity - used_quantity
      return nil if new_quantity < 0

      @repository.update(ingredient_id, quantity: new_quantity)
    end
  end
end
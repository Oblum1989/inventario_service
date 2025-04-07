module DomainServices
  class CheckAvailability
    def initialize(repository)
      @repository = repository
    end

    def call(ingredient_id, required_quantity)
      ingredient = @repository.find(ingredient_id)
      return false unless ingredient

      ingredient.quantity >= required_quantity
    end
  end
end

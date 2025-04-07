require_relative "../infrastructure/persistence/ingredient_repository_impl"
require_relative "../domains/services/check_availability"
require_relative "../domains/services/update_stock"

class IngredientService
  def initialize(repository = Persistence::IngredientRepositoryImpl.new)
    @repository = repository
    @check_availability = DomainServices::CheckAvailability.new(@repository)
    @update_stock = DomainServices::UpdateStock.new(@repository)
  end

  def list_all
    @repository.all
  end

  def find(id)
    @repository.find(id)
  end

  def create(params)
    @repository.create(params)
  end

  def update(id, params)
    @repository.update(id, params)
  end

  def delete(id)
    @repository.destroy(id)
  end

  def available?(id, quantity)
    @check_availability.call(id, quantity)
  end

  def reduce_stock(id, quantity)
    @update_stock.call(id, quantity)
  end
end
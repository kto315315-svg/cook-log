class ShoppingListsController < ApplicationController
  def show
    @all_recipes = current_user.recipes.order(:name)
    @recipes = current_user.recipes.where(id: shopping_recipe_ids)
  end

  def create
    session[:shopping_recipe_ids] = (params[:recipe_ids]&.map(&:to_i) || []).take(50)
    redirect_to shopping_list_path
  end

  private

  def shopping_recipe_ids
    session[:shopping_recipe_ids] || []
  end
end

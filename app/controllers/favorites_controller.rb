class FavoritesController < ApplicationController
  def index
    @my_list  = current_user.recipes.favorited.order(created_at: :desc)
    @ranking  = current_user.recipes.by_ranking
  end
end

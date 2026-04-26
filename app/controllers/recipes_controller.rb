class RecipesController < ApplicationController
  before_action :set_recipe, only: [:show, :edit, :update, :destroy, :toggle_favorite]

  def index
    @recipes = params[:q].present? ? current_user.recipes.search(params[:q]) : current_user.recipes
    @recipes = @recipes.order(created_at: :desc)
  end

  def show
  end

  def new
    @recipe = Recipe.new
    @recipe.ingredients.build
    @recipe.steps.build
  end

  def create
    @recipe = current_user.recipes.build(recipe_params)
    if @recipe.save
      redirect_to @recipe, notice: "レシピを登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @recipe.update(recipe_params)
      redirect_to @recipe, notice: "レシピを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @recipe.destroy!
    redirect_to recipes_path, notice: "レシピを削除しました"
  end

  def toggle_favorite
    @recipe.toggle_favorite!
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: @recipe }
    end
  end

  private

  def set_recipe
    @recipe = current_user.recipes.find(params[:id])
  end

  def recipe_params
    params.require(:recipe).permit(
      :name, :memo, :salt_note, :heat_note, :tips,
      :ease_rating, :taste_rating,
      ingredients_attributes: [:id, :name, :amount, :unit, :position, :_destroy],
      steps_attributes:       [:id, :body, :position, :_destroy]
    )
  end
end

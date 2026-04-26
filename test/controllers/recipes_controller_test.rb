require "test_helper"

class RecipesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @alice = users(:alice)
    @bob   = users(:bob)
    @alice_recipe = recipes(:karaage)
    @bob_recipe   = recipes(:bob_recipe)
  end

  test "未ログインはログインページにリダイレクト" do
    get recipe_path(@alice_recipe)
    assert_redirected_to new_user_session_path
  end

  test "他ユーザーのレシピIDを直打ちしても404" do
    sign_in @alice
    get recipe_path(@bob_recipe)
    assert_response :not_found
  end

  test "他ユーザーのレシピを編集しようとしても404" do
    sign_in @alice
    get edit_recipe_path(@bob_recipe)
    assert_response :not_found
  end

  test "他ユーザーのレシピをDELETEしても404" do
    sign_in @alice
    delete recipe_path(@bob_recipe)
    assert_response :not_found
  end

  test "自分のレシピは正常に表示できる" do
    sign_in @alice
    get recipe_path(@alice_recipe)
    assert_response :success
  end

  test "有効なパラメータでレシピを作成できる" do
    sign_in @alice
    assert_difference("Recipe.count") do
      post recipes_path, params: { recipe: { name: "新レシピ" } }
    end
    assert_redirected_to recipe_path(Recipe.last)
  end

  test "name が空だと create が失敗する" do
    sign_in @alice
    assert_no_difference("Recipe.count") do
      post recipes_path, params: { recipe: { name: "" } }
    end
    assert_response :unprocessable_entity
  end

  test "自分のレシピを更新できる" do
    sign_in @alice
    patch recipe_path(@alice_recipe), params: { recipe: { name: "更新後" } }
    assert_redirected_to recipe_path(@alice_recipe)
    assert_equal "更新後", @alice_recipe.reload.name
  end

  test "name が空だと update が失敗する" do
    sign_in @alice
    patch recipe_path(@alice_recipe), params: { recipe: { name: "" } }
    assert_response :unprocessable_entity
  end

  test "自分のレシピを削除できる" do
    sign_in @alice
    assert_difference("Recipe.count", -1) do
      delete recipe_path(@alice_recipe)
    end
    assert_redirected_to recipes_path
  end

  test "他ユーザーのレシピをPATCH toggle_favoriteしても404" do
    sign_in @alice
    patch toggle_favorite_recipe_path(@bob_recipe)
    assert_response :not_found
  end

  test "toggle_favorite でお気に入りが反転する" do
    sign_in @alice
    original = @alice_recipe.favorited
    patch toggle_favorite_recipe_path(@alice_recipe)
    assert_not_equal original, @alice_recipe.reload.favorited
  end
end

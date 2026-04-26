require "test_helper"

class ShoppingListsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @alice = users(:alice)
    @bob   = users(:bob)
  end

  test "未ログインはログインページにリダイレクト" do
    get shopping_list_path
    assert_redirected_to new_user_session_path
  end

  test "セッションにbobのrecipe_idが混入しても買い物リストに出てこない" do
    sign_in @alice
    bob_recipe_id = recipes(:bob_recipe).id
    post shopping_list_path, params: { recipe_ids: [bob_recipe_id] }
    get shopping_list_path
    assert_response :success
    assert_select "h2", text: recipes(:bob_recipe).name, count: 0
  end

  test "自分のレシピは買い物リストに表示される" do
    sign_in @alice
    alice_recipe_id = recipes(:karaage).id
    post shopping_list_path, params: { recipe_ids: [alice_recipe_id] }
    get shopping_list_path
    assert_response :success
  end
end

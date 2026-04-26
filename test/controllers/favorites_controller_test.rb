require "test_helper"

class FavoritesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @alice = users(:alice)
    @bob   = users(:bob)
  end

  test "未ログインはログインページにリダイレクト" do
    get favorites_path
    assert_redirected_to new_user_session_path
  end

  test "正常にお気に入り画面を表示できる" do
    sign_in @alice
    get favorites_path
    assert_response :success
  end

  test "my_list にはお気に入りのレシピ名が表示される" do
    sign_in @alice
    get favorites_path
    assert_match recipes(:karaage).name, response.body
    assert_no_match recipes(:bob_recipe).name, response.body
  end
end

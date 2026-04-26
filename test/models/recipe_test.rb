require "test_helper"

class RecipeTest < ActiveSupport::TestCase
  # バリデーション
  test "name が空だと無効" do
    recipe = Recipe.new(name: "")
    assert_not recipe.valid?
    assert recipe.errors[:name].present?
  end

  test "name があれば有効" do
    recipe = Recipe.new(name: "テストレシピ", user: users(:alice))
    assert recipe.valid?
  end

  test "ease_rating が 1〜5 なら有効" do
    (1..5).each do |n|
      recipe = Recipe.new(name: "r", ease_rating: n, user: users(:alice))
      assert recipe.valid?, "ease_rating=#{n} で invalid"
    end
  end

  test "ease_rating が範囲外なら無効" do
    recipe = Recipe.new(name: "r", ease_rating: 6, user: users(:alice))
    assert_not recipe.valid?
  end

  test "ease_rating が nil なら有効（任意項目）" do
    recipe = Recipe.new(name: "r", ease_rating: nil, user: users(:alice))
    assert recipe.valid?
  end

  # by_ranking スコープ
  test "by_ranking は両評価が揃ったレシピだけ含む" do
    results = Recipe.by_ranking
    assert_includes results, recipes(:karaage)
    assert_includes results, recipes(:ohitashi)
    assert_not_includes results, recipes(:no_rating)
    assert_not_includes results, recipes(:only_ease)
  end

  test "by_ranking は合計点の降順に並ぶ" do
    results = Recipe.by_ranking.to_a
    totals = results.map { |r| r.ease_rating + r.taste_rating }
    assert_equal totals, totals.sort.reverse
  end

  # search スコープ
  test "search は料理名で絞り込める" do
    results = Recipe.search("から揚げ")
    assert_includes results, recipes(:karaage)
    assert_not_includes results, recipes(:ohitashi)
  end

  test "search は材料名で絞り込める" do
    results = Recipe.search("鶏もも肉")
    assert_includes results, recipes(:karaage)
  end

  test "search のワイルドカード文字はエスケープされる" do
    assert_nothing_raised { Recipe.search("%").to_a }
    assert_nothing_raised { Recipe.search("_").to_a }
  end

  # favorited スコープ
  test "favorited はお気に入りのみ返す" do
    results = Recipe.favorited
    assert_includes results, recipes(:karaage)
    assert_not_includes results, recipes(:ohitashi)
  end

  # toggle_favorite!
  test "toggle_favorite! でフラグが反転する" do
    recipe = recipes(:karaage)
    assert recipe.favorited?
    recipe.toggle_favorite!
    assert_not recipe.reload.favorited?
    recipe.toggle_favorite!
    assert recipe.reload.favorited?
  end
end

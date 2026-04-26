require "test_helper"

class IngredientTest < ActiveSupport::TestCase
  def valid_ingredient(overrides = {})
    Ingredient.new({ recipe: recipes(:karaage), name: "塩", position: 0 }.merge(overrides))
  end

  test "name があれば有効" do
    assert valid_ingredient.valid?
  end

  test "name が空だと無効" do
    ing = valid_ingredient(name: "")
    assert_not ing.valid?
  end

  test "unit が UNITS 内なら有効" do
    Ingredient::UNITS.each do |u|
      assert valid_ingredient(unit: u).valid?, "unit=#{u} で invalid"
    end
  end

  test "unit が nil でも有効（任意）" do
    assert valid_ingredient(unit: nil).valid?
  end

  test "unit が空文字でも有効（フォームの未選択）" do
    assert valid_ingredient(unit: "").valid?
  end

  test "unit が UNITS 外なら無効" do
    ing = valid_ingredient(unit: "oz")
    assert_not ing.valid?
  end

  test "position が整数なら有効" do
    assert valid_ingredient(position: 0).valid?
    assert valid_ingredient(position: 3).valid?
  end

  test "position が nil なら無効" do
    ing = valid_ingredient(position: nil)
    assert_not ing.valid?
  end
end

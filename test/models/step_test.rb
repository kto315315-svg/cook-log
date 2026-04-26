require "test_helper"

class StepTest < ActiveSupport::TestCase
  def valid_step(overrides = {})
    Step.new({ recipe: recipes(:karaage), body: "手順", position: 1 }.merge(overrides))
  end

  test "body と position があれば有効" do
    assert valid_step.valid?
  end

  test "body が空だと無効" do
    assert_not valid_step(body: "").valid?
  end

  test "position が nil だと無効" do
    assert_not valid_step(position: nil).valid?
  end

  test "position が整数でなければ無効" do
    assert_not valid_step(position: 1.5).valid?
  end
end

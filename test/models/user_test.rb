require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "有効なメールとパスワードがあれば有効" do
    user = User.new(email: "test@example.com", password: "password")
    assert user.valid?
  end

  test "メールなしは無効" do
    user = User.new(email: "", password: "password")
    assert_not user.valid?
    assert user.errors[:email].present?
  end

  test "不正なメール形式は無効" do
    user = User.new(email: "not-an-email", password: "password")
    assert_not user.valid?
    assert user.errors[:email].present?
  end

  test "メール重複は無効" do
    user = User.new(email: users(:alice).email, password: "password")
    assert_not user.valid?
    assert user.errors[:email].present?
  end

  test "パスワードなしは無効" do
    user = User.new(email: "new@example.com", password: "")
    assert_not user.valid?
    assert user.errors[:password].present?
  end

  test "パスワードが6文字未満は無効" do
    user = User.new(email: "new@example.com", password: "short")
    assert_not user.valid?
    assert user.errors[:password].present?
  end
end

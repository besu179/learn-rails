require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @user = User.new(name: "Example User", email: "user@example.com", password: "password", password_confirmation: "password")
  end

  test "should be valid" do
    assert @user.valid?
  end

  test "name should be present" do
    @user.name = "     "
    assert_not @user.valid?
  end

  test "email should be present" do
    @user.email = "     "
    assert_not @user.valid?
  end

  test "name should not be too long" do
    @user.name = "a" * 51
    assert_not @user.valid?
  end

  test "email should not be too long" do
    @user.email = "a" * 244 + "@example.com"
    assert_not @user.valid?
  end

  test "email validation should accept valid addresses" do
    valid_addresses = %w[user@example.com USER@foo.COM A_US-ER@foo.bar.org first.last@foo.jp alice+bob@baz.cn]
    valid_addresses.each do |valid_address|
      @user.email = valid_address
      assert @user.valid?, "#{valid_address.inspect} should be valid"
    end
  end

  test "email validation should reject invalid addresses" do
    invalid_addresses = %w[user@example,com user_at_foo.org user.name@example. foo@bar_baz.com foo@bar+baz.com]
    invalid_addresses.each do |invalid_address|
      @user.email = invalid_address
      assert_not @user.valid?, "#{invalid_address.inspect} should be invalid"
    end
  end

  test "email addresses should be saved as lowercase" do
    mixed_case_email = "Foo@ExAMPle.CoM"
    @user.email = mixed_case_email
    @user.save
    assert_equal mixed_case_email.downcase, @user.reload.email
  end

  test "email address should be unique" do
    duplicate_user = @user.dup
    duplicate_user.email = @user.email.upcase
    @user.save
    assert_not duplicate_user.valid?
  end

  test "password should be present (nonblank)" do
    @user.password = @user.password_confirmation = " " * 6
    assert_not @user.valid?
  end

  test "password should have a minimum length" do
    @user.password = @user.password_confirmation = "a" * 5
    assert_not @user.valid?
  end

  test "authenticated? should return false for a user with nil digest" do
    assert_not @user.authenticated?(:remember, "")
  end

  test "associated microposts should be destroyed" do
    @user.save
    @user.microposts.create!(content: "Lorem ipsum")
    assert_difference "Micropost.count", -1 do
      @user.destroy
    end
  end

  test "remember should return remember token" do
    @user.remember
    assert_not_nil @user.remember_token
  end

  test "session_token should return remember digest when remember_digest is not nil" do
    @user.remember
    assert_equal @user.remember_digest, @user.session_token
  end

  test "session_token should return remember digest when remember_digest is nil" do
    @user.remember_digest = nil
    assert_equal @user.remember, @user.session_token
  end

  test "activation token and digest are set on create" do
    assert_nil @user.activation_token
    assert_nil @user.activation_digest

    @user.save

    assert_not_nil @user.activation_token
    assert_not_nil @user.activation_digest
  end

  test "activate should change activated and activated_at" do
    @user.save
    assert_not @user.activated?
    assert_nil @user.activated_at

    @user.activate

    assert @user.activated?
    assert_not_nil @user.activated_at
  end

  test "authenticated? returns false for with incorrect token" do
      @user.remember
      assert_not @user.authenticated?(:remember, "")
  end

   test "authenticated? returns false with nil digest" do
      assert_not @user.authenticated?(:remember, "")
  end
end

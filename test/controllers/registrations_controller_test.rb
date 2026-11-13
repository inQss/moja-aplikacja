require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "should get sign up page" do
    get sign_up_path

    assert_response :success
  end

  test "should create a new account" do
    assert_difference("User.count", 1) do
      post sign_up_path, params: {
        user: {
          email_address: "new-user@example.com",
          password: "password",
          password_confirmation: "password"
        }
      }
    end

    assert_redirected_to root_path
    assert cookies[:session_id]
    assert_equal "new-user@example.com", User.find_by(email_address: "new-user@example.com").email_address
  end

  test "should reject an existing email address" do
    assert_no_difference("User.count") do
      post sign_up_path, params: {
        user: {
          email_address: users(:one).email_address,
          password: "password",
          password_confirmation: "password"
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should reject non matching passwords" do
    assert_no_difference("User.count") do
      post sign_up_path, params: {
        user: {
          email_address: "new-user@example.com",
          password: "password",
          password_confirmation: "different-password"
        }
      }
    end

    assert_response :unprocessable_entity
  end
end

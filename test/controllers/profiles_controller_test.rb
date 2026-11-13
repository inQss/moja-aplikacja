require "test_helper"

class ProfilesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in_as(@user)
  end

  test "incorrect current password blocks profile update" do
    original_email = @user.email_address

    patch profile_path, params: {
      user: {
        email_address: "changed@example.com",
        current_password: "incorrect-password"
      }
    }

    assert_response :unprocessable_entity
    assert_equal original_email, @user.reload.email_address
    assert_includes response.body, "Current password is incorrect."
  end

  test "changing password invalidates other sessions but keeps current session" do
    current_session_id = Current.session.id
    other_session = @user.sessions.create!

    patch profile_path, params: {
      user: {
        email_address: @user.email_address,
        current_password: "password",
        password: "new-password",
        password_confirmation: "new-password"
      }
    }

    assert_redirected_to profile_path
    assert Session.exists?(current_session_id)
    assert_not Session.exists?(other_session.id)
    assert @user.reload.authenticate("new-password")
  end

  test "changing email does not invalidate other sessions" do
    other_session = @user.sessions.create!

    patch profile_path, params: {
      user: {
        email_address: "updated@example.com",
        current_password: "password"
      }
    }

    assert_redirected_to profile_path
    assert_equal "updated@example.com", @user.reload.email_address
    assert Session.exists?(other_session.id)
  end
end

require "test_helper"

class AuthenticationSecurityTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "logout destroys the current session" do
    sign_in_as(@user)
    session_id = Current.session.id

    delete session_path

    assert_redirected_to new_session_path
    assert_not Session.exists?(session_id)
  end

  test "password reset invalidates all existing sessions" do
    sign_in_as(@user)
    session_id = Current.session.id
    token = @user.password_reset_token

    put password_path(token), params: {
      password: "new-password",
      password_confirmation: "new-password"
    }

    assert_redirected_to new_session_path
    assert_not Session.exists?(session_id)
    assert @user.reload.authenticate("new-password")
  end
end

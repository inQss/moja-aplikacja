require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @task = tasks(:one)
    sign_in_as(@user)
  end

  test "should get index" do
    get tasks_url

    assert_response :success
    assert_includes response.body, "User One Task"
    assert_not_includes response.body, "User Two Task"
  end

  test "should get new" do
    get new_task_url
    assert_response :success
  end

  test "should create task" do
    assert_difference("Task.count", 1) do
      post tasks_url, params: {
        task: {
          completed: @task.completed,
          description: @task.description,
          title: "A newly created task",
          priority: "high"
        }
      }
    end

    assert_redirected_to task_url(Task.last)
    assert_equal @user.id, Task.last.user_id
  end

  test "should show task" do
    get task_url(@task)
    assert_response :success
  end

  test "should get edit" do
    get edit_task_url(@task)
    assert_response :success
  end

  test "should update task" do
    patch task_url(@task), params: {
      task: {
        completed: @task.completed,
        description: @task.description,
        title: "Updated task",
        priority: "high"
      }
    }

    assert_redirected_to task_url(@task)
    assert_equal "Updated task", @task.reload.title
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete task_url(@task)
    end

    assert_redirected_to tasks_url
  end

  test "should not access another user's task" do
    other_user_task = tasks(:two)

    get task_url(other_user_task)

    assert_response :not_found
  end
end

class TasksController < ApplicationController
  before_action :set_task, only: %i[ show edit update destroy ]

  # GET /tasks or /tasks.json

def index
  @all_tasks = Current.user.tasks.order(created_at: :desc)

  @total_tasks = @all_tasks.count
  @completed_tasks = @all_tasks.where(completed: true).count
  @pending_tasks = @all_tasks.where(completed: [false, nil]).count

  @overdue_tasks = @all_tasks.where(completed: [false, nil])
                             .where("due_date < ?", Date.current).count

  @due_today_tasks = @all_tasks.where(completed: [false, nil])
                               .where(due_date: Date.current).count

  @upcoming_tasks = @all_tasks.where(completed: [false, nil])
                              .where("due_date > ?", Date.current).count


  @active_on_time_tasks = @pending_tasks - @overdue_tasks
  @completed_percent = @total_tasks.positive? ? (@completed_tasks * 100 / @total_tasks) : 0
  @overdue_percent = @total_tasks.positive? ? (@overdue_tasks * 100 / @total_tasks) : 0
  @active_percent = 100 - @completed_percent - @overdue_percent

  @progress = if @total_tasks.positive?
    (@completed_tasks.to_f / @total_tasks * 100).round
  else
    0
  end

  @filter = params[:filter].presence || "all"

  @tasks = case @filter
  when "completed"
    @all_tasks.where(completed: true)
  when "in_progress"
    @all_tasks.where(completed: [false, nil])
  else
    @all_tasks
  end

  if params[:q].present?
    query = "%#{ActiveRecord::Base.sanitize_sql_like(params[:q].strip)}%"
    @tasks = @tasks.where("title LIKE :query OR description LIKE :query", query: query)
  end

  allowed_sorts = %w[newest oldest priority title]
  @sort = allowed_sorts.include?(params[:sort]) ? params[:sort] : "newest"

  @tasks = case @sort
  when "oldest"
    @tasks.reorder(created_at: :asc)
  when "priority"
    @tasks.reorder(Arel.sql("CASE priority WHEN 'high' THEN 1 WHEN 'medium' THEN 2 WHEN 'low' THEN 3 ELSE 4 END ASC"), created_at: :desc)
  when "title"
    @tasks.reorder(title: :asc)
  else
    @tasks.reorder(created_at: :desc)
  end
end



  # GET /tasks/1 or /tasks/1.json
  def show
  end

  # GET /tasks/new
  def new
    @task = Current.user.tasks.new
  end

  # GET /tasks/1/edit
  def edit
  end

  # POST /tasks or /tasks.json
  def create
    @task = Current.user.tasks.new(task_params)

    respond_to do |format|
      if @task.save
        format.html { redirect_to @task, notice: "Task was successfully created." }
        format.json { render :show, status: :created, location: @task }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @task.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /tasks/1 or /tasks/1.json
  def update
    respond_to do |format|
      if @task.update(task_params)
        format.html { redirect_to(params[:return_to] == "tasks" ? tasks_path : @task, notice: "Task was successfully updated.", status: :see_other) }
        format.json { render :show, status: :ok, location: @task }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @task.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /tasks/1 or /tasks/1.json
  def destroy
    @task.destroy!

    respond_to do |format|
      format.html { redirect_to tasks_path, notice: "Task was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

    private

  def set_task
    @task = Current.user.tasks.find(params.expect(:id))
  end

  def task_params
  params.expect(task: [ :title, :description, :completed, :priority, :due_date ])
end


end

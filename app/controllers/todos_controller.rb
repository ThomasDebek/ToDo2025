class TodosController < ApplicationController
  # Callback: ustawia @todo dla wybranych akcji
  before_action :set_todo, only: %i[show edit update destroy]

  # GET /todos
  def index
    # Pobiera wszystkie todos, najnowsze jako pierwsze
    @todos = Todo.order(created_at: :desc)
  end

  # GET /todos/:id
  def show
    # @todo ustawiony w set_todo
  end

  # GET /todos/new
  def new
    @todo = Todo.new
  end

  # POST /todos
  def create
    result = Todos::Create.new.call(todo_params)
    if result.success?
      redirect_to todos_path, notice: "Zadanie dodane."
    else
      @todo = result.failure
      render :new, status: :unprocessable_entity
    end
  end

  # GET /todos/:id/edit
  def edit
    # @todo ustawiony w set_todo
  end

  def toggle
    @todo = Todo.find(todo_params)
    @todo.update(done: !@todo.done)
    redirect_to todos_path, notice: "Zadanie zaktualizowane."
  end

  # PATCH/PUT /todos/:id
  def update
    if @todo.update(todo_params)
      redirect_to @todo, notice: "Zadanie zaktualizowane."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /todos/:id
  def destroy
    @todo.destroy
    redirect_to todos_path, notice: "Zadanie usunięte."
  end

  private

  # Callback: znajdź todo po ID
  def set_todo
    @todo = Todo.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to todos_path, alert: "Todo nie znaleziony"
  end

  # Mocne parametry
  def todo_params
    params.require(:todo).permit(:title, :description, :done)
  end
end
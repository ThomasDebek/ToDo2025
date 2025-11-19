class TodosController < ApplicationController
  def index
    @todos = Todo.all.order(created_at: :desc)
  end

  def show
    @todo = Todo.find(params[:id])
  end

  def new
    @todo =  Todo.new
  end

  def edit
    @todo = Todo.find(params[:id])
  end
end

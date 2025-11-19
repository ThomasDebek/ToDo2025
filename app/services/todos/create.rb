module Todos
  class Create
    include Dry::Monads[:result]

    def call(params)
      todo = Todo.new(params)
      if todo.save
        Success(todo)
      else
        Failure(todo)
      end
    end
  end
end
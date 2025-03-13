defmodule Todo.Application do
  use Application

  def start(_, _) do
    Todo.System.run()
  end
end

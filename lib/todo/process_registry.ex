defmodule Todo.ProcessRegistry do
  def start() do
    Registry.start_link(keys: :unique, name: __MODULE__)
  end
end

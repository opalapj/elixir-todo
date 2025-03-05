defmodule Todo.ProcessRegistry do
  def start() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = Registry.start_link(keys: :unique, name: __MODULE__)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end
end

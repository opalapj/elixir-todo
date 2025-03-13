defmodule Todo.System do
  def run() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    children = [
      Todo.ProcessRegistry,
      Todo.Database,
      Todo.Cache
    ]

    r =
      Supervisor.start_link(
        children,
        strategy: :one_for_one,
        name: __MODULE__
      )

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end
end

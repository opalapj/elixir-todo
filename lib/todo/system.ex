defmodule Todo.System do
  def run() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    children = [
      %{
        id: Todo.Cache,
        start: {Todo.Cache, :start, []}
      },
      %{
        id: Todo.Database,
        start: {Todo.Database, :start, []}
      }
    ]

    Supervisor.start_link(
      children,
      strategy: :one_for_one
    )

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
  end
end

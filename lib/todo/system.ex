defmodule Todo.System do
  def run() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    children = [
      %{
        id: Todo.ProcessRegistry,
        start: {Todo.ProcessRegistry, :start_link, []}
      },
      %{
        id: Todo.Database,
        start: {Todo.Database, :start_link, []}
      },
      %{
        id: Todo.Cache,
        start: {Todo.Cache, :start_link, []}
      }
    ]

    Supervisor.start_link(
      children,
      strategy: :one_for_one
    )

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
  end
end

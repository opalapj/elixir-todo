defmodule Todo.ProcessRegistry do
  def start_link() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = Registry.start_link(keys: :unique, name: __MODULE__)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  def via_tuple(key) do
    {:via, Registry, {__MODULE__, key}}
  end

  def child_spec(_) do
    Supervisor.child_spec(
      Registry,  # Registry's child spec has type: :supervisor.
      id: __MODULE__,
      start: {__MODULE__, :start_link, []}
    )
  end
end

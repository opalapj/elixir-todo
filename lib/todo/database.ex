defmodule Todo.Database do
  @pool_size 3
  @db_folder "./database"

  def start_link() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    File.mkdir_p!(@db_folder)
    children = Enum.map(1..@pool_size, &worker_spec/1)
    r = Supervisor.start_link(children, strategy: :one_for_one, name: __MODULE__)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  defp worker_spec(worker_id) do
    %{
      id: worker_id,
      start: {Todo.DatabaseWorker, :start_link, [{@db_folder, worker_id}]},
      type: :worker
    }
  end

  def child_spec(_) do
    %{
      id: __MODULE__,
      start: {__MODULE__, :start_link, []},
      type: :supervisor
    }
  end

  def store(key, data) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    key
    |> choose_worker()
    |> Todo.DatabaseWorker.store(key, data)

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
  end

  def get(key) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    r =
      key
      |> choose_worker()
      |> Todo.DatabaseWorker.get(key)

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  defp choose_worker(key) do
    :erlang.phash2(key, @pool_size) + 1
  end
end

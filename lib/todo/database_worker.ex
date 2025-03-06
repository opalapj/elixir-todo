defmodule Todo.DatabaseWorker do
  use GenServer

  def start_link({db_folder, worker_id}) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.start_link(__MODULE__, db_folder, name: via_tuple(worker_id))
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  def store(worker_id, key, data) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.cast(via_tuple(worker_id), {:store, key, data})
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  def get(worker_id, key) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.call(via_tuple(worker_id), {:get, key})
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  @impl GenServer
  def init(db_folder) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:ok, db_folder}
  end

  @impl GenServer
  def handle_cast({:store, key, data}, db_folder) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    db_folder
    |> filepath(key)
    |> File.write(:erlang.term_to_binary(data))

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:noreply, db_folder}
  end

  @impl GenServer
  def handle_call({:get, key}, _, db_folder) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    data =
      case File.read(filepath(db_folder, key)) do
        {:ok, binary} ->
          IO.puts("long running file reading")
          :timer.sleep(3000)
          :erlang.binary_to_term(binary)

        _ ->
          nil
      end

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:reply, data, db_folder}
  end

  defp filepath(db_folder, key) do
    Path.join(db_folder, to_string(key))
  end

  defp via_tuple(worker_id) do
    Todo.ProcessRegistry.via_tuple({__MODULE__, worker_id})
  end
end

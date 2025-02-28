defmodule Todo.DatabaseWorker do
  use GenServer

  def start(db_folder) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.start(__MODULE__, db_folder)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  def store(worker_pid, key, data) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.cast(worker_pid, {:store, key, data})
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  def get(worker_pid, key) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.call(worker_pid, {:get, key})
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
end

defmodule Todo.Database do
  @moduledoc """
  A module to help storing data.

  Clients will provide a key and the corresponding data. The data will be stored
  in the file that bears the same name as the key.
  """

  use GenServer

  @database_dir "./database"

  @doc """
  Starts a GenServer process which makes database directory.
  """
  @spec start() :: {:ok, pid}
  def start() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.start(__MODULE__, nil, name: __MODULE__)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  @doc """
  Stores data in database directory under specified key.
  """
  @spec store(String.t(), term) :: :ok
  def store(key, data) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.cast(__MODULE__, {:store, key, data})
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  @doc """
  Get data from database directory under specified key.
  """
  @spec get(String.t()) :: term
  def get(key) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.call(__MODULE__, {:get, key}, :infinity)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  defp choose_worker(key) do
    GenServer.call(__MODULE__, {:choose_worker, key})
  end

  @impl GenServer
  def init(_) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    File.mkdir_p(@database_dir)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:ok, start_workers()}
  end

  @impl GenServer
  def handle_cast({:store, key, data}, state) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    key
    |> filepath()
    |> File.write(:erlang.term_to_binary(data))

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:noreply, state}
  end

  @impl GenServer
  def handle_call({:get, key}, _, state) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    data =
      case File.read(filepath(key)) do
        {:ok, binary} ->
          IO.puts("long running file reading")
          :timer.sleep(3000)
          :erlang.binary_to_term(binary)

        _ ->
          nil
      end

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:reply, data, state}
  end

  @impl GenServer
  def handle_call({:choose_worker, key}, _, workers) do
    worker_key = :erlang.phash2(key, 3)
    {:reply, Map.get(workers, worker_key), workers}
  end

  defp filepath(key) do
    Path.join(@database_dir, to_string(key))
  end

  defp start_workers() do
    for index <- 1..3, into: %{} do
      {:ok, pid} = Todo.DatabaseWorker.start(@database_dir)
      {index - 1, pid}
    end
  end
end

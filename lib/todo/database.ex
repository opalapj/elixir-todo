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
    GenServer.start(__MODULE__, nil, name: __MODULE__)
  end

  @doc """
  Stores data in database directory under specified key.
  """
  @spec store(String.t(), term) :: :ok
  def store(key, data) do
    GenServer.cast(__MODULE__, {:store, key, data})
  end

  @doc """
  Get data from database directory under specified key.
  """
  @spec get(String.t()) :: term
  def get(key) do
    GenServer.call(__MODULE__, {:get, key})
  end

  @impl GenServer
  def init(_) do
    File.mkdir_p(@database_dir)
    {:ok, nil}
  end

  @impl GenServer
  def handle_cast({:store, key, data}, state) do
    key
    |> filepath()
    |> File.write(:erlang.term_to_binary(data))

    {:noreply, state}
  end

  @impl GenServer
  def handle_call({:get, key}, _, state) do
    data =
      case File.read(filepath(key)) do
        {:ok, binary} -> :erlang.binary_to_term(binary)
        _ -> nil
      end

    {:reply, data, state}
  end

  defp filepath(key) do
    Path.join(@database_dir, to_string(key))
  end
end

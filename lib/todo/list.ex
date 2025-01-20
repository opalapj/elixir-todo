defmodule Todo.List do
  @moduledoc """
  A module to help create a task list (aka 'to-do list').

  The basic version of the to-do list will support the following features:
  - creating a new to-do list (`Todo.List.new/1`),
  - adding new entries to to-do list (`Todo.List.add_entry/2`),
  - querying a to-do list (`Todo.List.entries/2`).
  """

  defstruct new_entry_id: 1, entries: %{}

  @typedoc """
  Represents struct with :new_entry_id as positive integer and :entries as map.
  """
  @type t :: %__MODULE__{new_entry_id: entry_id, entries: entries}
  @type entries :: %{entry_id => entry}
  @type entry :: map
  @type entry_id :: pos_integer
  @type date :: {year :: integer, month :: integer, day :: integer}

  @doc """
  Create completely new to-do list or from existing list of tasks.

  ## empty list

      empty_list = Todo.List.new()

  ## existing list

      existing_list = Todo.List.new([%{date: {2025, 01, 21}, subject: "Dentist"}])
  """
  @spec new() :: Todo.List.t()
  @spec new([Todo.List.entry()]) :: Todo.List.t()
  def new(entries \\ []) do
    Enum.reduce(
      entries,
      %Todo.List{},
      fn entry, todo_list -> add_entry(todo_list, entry) end
    )
  end

  @doc """
  Add new entry to to-do list.

      todo_list = Todo.List.new() |>
      Todo.List.add_entry(%{date: {2025, 01, 21}, subject: "Dentist"})
  """
  @spec add_entry(Todo.List.t(), Todo.List.entry()) :: Todo.List.t()
  def add_entry(todo_list, entry) do
    new_entry_id = todo_list.new_entry_id
    new_entry = Map.put(entry, :id, new_entry_id)
    updated_entries = Map.put(todo_list.entries, new_entry_id, new_entry)
    %Todo.List{todo_list | entries: updated_entries, new_entry_id: new_entry_id + 1}
  end

  @doc """
  Query a to-do list for specific date.

      todo_list = Todo.List.new() |>
      Todo.List.add_entry(%{date: {2025, 01, 21}, subject: "Dentist"}) |>
      Todo.List.add_entry(%{date: {2025, 01, 23}, subject: "Shopping"}) |>
      Todo.List.add_entry(%{date: {2025, 01, 21}, subject: "Movies"})

      Todo.List.entries(todo_list, {2025, 01, 21})
  """
  @spec entries(Todo.List.t(), Todo.List.date()) :: [Todo.List.entry()]
  def entries(todo_list, date) do
    todo_list.entries
    |> Map.values()
    |> Enum.filter(fn entry -> entry.date == date end)
  end

  # def update_entry(todo_list, entry_id, updater_fun) do
  #   case Map.fetch(todo_list.entries, entry_id) do
  #     :error ->
  #       todo_list
  #
  #     {:ok, old_entry} ->
  #       new_entry = updater_fun.(old_entry)
  #       new_entries = Map.put(todo_list.entries, new_entry.id, new_entry)
  #       %Todo.List{todo_list | entries: new_entries}
  #   end
  # end

  # def delete_entry(todo_list, entry_id) do
  #   %Todo.List{todo_list | entries: Map.delete(todo_list.entries, entry_id)}
  # end
end

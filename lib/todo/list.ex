defmodule Todo.List do
  defstruct [new_entry_id: 1, entries: %{}]

  def new(entries \\ []) do
    Enum.reduce(
      entries,
      %Todo.List{},
      fn entry, todo_list -> add_entry(todo_list, entry) end
    )
  end

  def add_entry(todo_list, entry) do
    new_entry_id = todo_list.new_entry_id
    new_entry = Map.put(entry, :id, new_entry_id)
    updated_entries = Map.put(todo_list.entries, new_entry_id, new_entry)
    %Todo.List{todo_list | entries: updated_entries, new_entry_id: new_entry_id + 1}
  end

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

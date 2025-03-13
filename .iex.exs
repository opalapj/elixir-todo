File.rm_rf("./database")  # Remove database directory at first.

IO.write("\n")
# Todo.System.run()

IO.write("\n")
IO.inspect(main_pid = self(), label: "main pid")
IO.inspect(Process.info(main_pid, [:registered_name, :links]), label: "main registered name & links")

IO.write("\n")
IO.inspect(system_supervisor_pid = Process.whereis(Todo.System), label: "system_supervisor pid")
IO.inspect(Process.info(system_supervisor_pid, [:registered_name, :links]), label: "system_supervisor registered name & links")
IO.inspect(Supervisor.which_children(system_supervisor_pid), label: "system_supervisor children")

IO.write("\n")
IO.inspect(registry_pid = Process.whereis(Todo.ProcessRegistry), label: "registry pid")
IO.inspect(Process.info(registry_pid, [:registered_name, :links]), label: "registry registered name & links")
IO.inspect(Supervisor.which_children(registry_pid), label: "registry children")
IO.inspect(Registry.select(Todo.ProcessRegistry, [{{:"$1", :"$2", :"$3"}, [], [{{:"$1", :"$2", :"$3"}}]}]), label: "registry content")

IO.write("\n")
IO.inspect(db_supervisor_pid = Process.whereis(Todo.Database), label: "db_supervisor pid")
IO.inspect(Process.info(db_supervisor_pid, [:registered_name, :links]), label: "db_supervisor registered name & links")
IO.inspect(Supervisor.which_children(db_supervisor_pid), label: "db_supervisor children")

IO.write("\n")
IO.inspect(cache_supervisor_pid = Process.whereis(Todo.Cache), label: "cache_supervisor pid")
IO.inspect(Process.info(cache_supervisor_pid, [:registered_name, :links]), label: "cache_supervisor registered name & links")
IO.inspect(DynamicSupervisor.which_children(cache_supervisor_pid), label: "cache_supervisor children")

# Process.exit(cache_pid, :kill)
# Process.exit(system_supervisor_pid, :kill)
# Process.exit(registry_pid, :kill)

# Test Todo.Cache.server_process
# Completely new list should be created, so Todo.List.new should be called.

IO.write("\n")
IO.inspect(:erlang.phash2("my_list", 3) + 1, label: "worker number for my_list")
IO.inspect(:erlang.phash2("her_list", 3) + 1, label: "worker number for her_list")

IO.write("\n")
IO.puts("new my_list, start")
my_list = Todo.Cache.server_process("my_list")
IO.puts("new my_list, end")
IO.puts("new her_list, start")
her_list = Todo.Cache.server_process("her_list")
IO.puts("new her_list, end")

IO.write("\n")
IO.inspect(DynamicSupervisor.which_children(cache_supervisor_pid), label: "cache_supervisor children")

# Test Todo.Server.add_entry
Todo.Server.add_entry(my_list, %{date: {2025, 01, 21}, subject: "Barber"})
Todo.Server.add_entry(my_list, %{date: {2025, 01, 22}, subject: "Party"})
Todo.Server.add_entry(my_list, %{date: {2025, 01, 23}, subject: "Hangover"})

# Test Todo.Server.entries
IO.inspect(Todo.Server.entries(my_list, {2025, 01, 22}), label: "entries")

# Test presence of "my_list" server in process registry.
IO.inspect(Registry.select(Todo.ProcessRegistry, [{{:"$1", :"$2", :"$3"}, [], [{{:"$1", :"$2", :"$3"}}]}]), label: "registry content")

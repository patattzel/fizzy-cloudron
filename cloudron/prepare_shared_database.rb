# Cloudron provides one MySQL database. Rails normally loads a schema only
# when that database has no schema_migrations table, so prepare the shared
# schemas before db:prepare tries to migrate them.
tasks = ActiveRecord::Tasks::DatabaseTasks
shared_database = ENV.fetch("MYSQL_DATABASE")
schema_markers = {
  "primary" => "schema_migrations",
  "cable" => "solid_cable_messages",
  "queue" => "solid_queue_semaphores",
  "cache" => "solid_cache_entries"
}

schema_markers.each do |name, table|
  tasks.with_temporary_pool_for_each(name: name) do |pool|
    next unless pool.db_config.database == shared_database

    pool.with_connection do |connection|
      tasks.load_schema(pool.db_config) unless connection.data_source_exists?(table)
    end
  end
end

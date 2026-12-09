# A migration run from another process, a runner or the test suite, changes the
# columns behind the back of a running dev server. Rails does not notice: a write
# to a new column passes validation and is then dropped without an error. After
# every code reload in development, read the columns again when schema.rb changed.
if Rails.env.development?
  schema_changed_at = File.mtime(Rails.root.join('db/schema.rb'))

  Rails.application.config.to_prepare do
    changed_at = File.mtime(Rails.root.join('db/schema.rb'))
    next if changed_at == schema_changed_at

    schema_changed_at = changed_at
    ActiveRecord::Base.connection.schema_cache.clear!
  end
end

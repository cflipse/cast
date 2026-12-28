RSpec.configure do |config|
  # Filter all gems installed inside your .direnv folder at once
  config.backtrace_exclusion_patterns << %r{/ruby/gems/}
end

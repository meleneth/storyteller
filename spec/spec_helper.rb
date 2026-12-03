require "simplecov"
SimpleCov.start do
  add_filter "/spec/"
  enable_coverage :branch
end
require "storyteller"
require "stringio"
require "tmpdir"
require "open3"
RSpec.configure do |config|
  config.disable_monkey_patching!
  config.order = :random
end

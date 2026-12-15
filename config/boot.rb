ENV['BUNDLE_GEMFILE'] ||= File.expand_path('../Gemfile', __dir__)

# ActiveSupport 6.1 assumes ::Logger is already loaded, which concurrent-ruby
# no longer guarantees (since 1.3.5).
require 'logger'

require 'bundler/setup' # Set up gems listed in the Gemfile.

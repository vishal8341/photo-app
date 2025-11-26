# frozen_string_literal: true

# Monkey patch to fix Rails 5.0 compatibility with Ruby 3.3.9
# The delegate method doesn't handle keyword arguments correctly in Ruby 3.x
if RUBY_VERSION >= '3.0'
  module ActiveRecord
    module Type
      class << self
        # Override the delegated method to properly handle keyword arguments
        def add_modifier(options, klass, **kwargs)
          registry.add_modifier(options, klass, **kwargs)
        end
      end
    end
  end
end


# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "hookfreight"
  spec.version       = "0.1.0"
  spec.authors       = ["Hookfreight"]
  spec.email         = ["support@hookfreight.com"]

  spec.summary       = "Official Ruby SDK for Hookfreight"
  spec.description   = "Capture, inspect, replay, and reliably deliver webhooks with Hookfreight."
  spec.homepage      = "https://github.com/Hookfreight/hookfreight-ruby"
  spec.license       = "Apache-2.0"

  spec.required_ruby_version = ">= 3.1"

  spec.files = Dir.glob("lib/**/*.rb") + ["README.md", "LICENSE", "hookfreight.gemspec"]
  spec.require_paths = ["lib"]
end

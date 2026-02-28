# frozen_string_literal: true

require "hookfreight"

client = Hookfreight::Client.new(
  config: Hookfreight::Config.new(api_key: ENV["HOOKFREIGHT_API_KEY"])
)

puts client.deliveries.list("limit" => 10)

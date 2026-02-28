# frozen_string_literal: true

module Hookfreight
  class Client
    attr_reader :apps, :endpoints, :events, :deliveries

    def initialize(config: Config.new)
      http = HTTPClient.new(config)
      @apps = Services::Apps.new(http)
      @endpoints = Services::Endpoints.new(http)
      @events = Services::Events.new(http)
      @deliveries = Services::Deliveries.new(http)
    end
  end
end

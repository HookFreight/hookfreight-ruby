# frozen_string_literal: true

module Hookfreight
  class Config
    attr_accessor :api_key, :base_url, :timeout

    def initialize(api_key: nil, base_url: "https://api.hookfreight.com/v1", timeout: 30)
      @api_key = api_key
      @base_url = base_url.to_s.sub(%r{/+$}, "")
      @timeout = timeout
    end
  end
end

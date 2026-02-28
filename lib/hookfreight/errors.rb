# frozen_string_literal: true

module Hookfreight
  class Error < StandardError; end

  class APIError < Error
    attr_reader :status, :body, :server_message

    def initialize(status, body)
      @status = status
      @body = body
      @server_message = body.is_a?(Hash) ? body["message"] : nil
      super(@server_message || "API request failed with status #{status}")
    end
  end

  class ValidationError < APIError
    attr_reader :errors

    def initialize(body)
      super(400, body)
      @errors = body.is_a?(Hash) && body["errors"].is_a?(Array) ? body["errors"] : []
    end
  end

  class AuthenticationError < APIError
    def initialize(body)
      super(401, body)
    end
  end

  class PermissionError < APIError
    def initialize(body)
      super(403, body)
    end
  end

  class NotFoundError < APIError
    def initialize(body)
      super(404, body)
    end
  end

  class ConnectionError < Error; end
end

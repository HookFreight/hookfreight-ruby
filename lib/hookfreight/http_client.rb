# frozen_string_literal: true

require "json"
require "net/http"
require "uri"

module Hookfreight
  class HTTPClient
    SDK_VERSION = "0.1.0"

    def initialize(config)
      @config = config
    end

    def get(path, query = nil)
      request("GET", path, query: query)
    end

    def post(path, body = nil)
      request("POST", path, body: body)
    end

    def put(path, body = nil)
      request("PUT", path, body: body)
    end

    def delete(path)
      request("DELETE", path)
    end

    private

    def request(method, path, body: nil, query: nil)
      uri = build_uri(path, query)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"
      http.read_timeout = @config.timeout
      http.open_timeout = @config.timeout

      request_klass = Net::HTTP.const_get(method.capitalize)
      req = request_klass.new(uri)
      req["Content-Type"] = "application/json"
      req["User-Agent"] = "hookfreight-ruby/#{SDK_VERSION}"
      req["Authorization"] = "Bearer #{@config.api_key}" if @config.api_key && !@config.api_key.empty?
      req.body = JSON.generate(body) unless body.nil?

      response = http.request(req)
      parsed = decode_body(response.body, response["Content-Type"].to_s)

      status = response.code.to_i
      raise build_error(status, parsed) unless status.between?(200, 299)

      parsed
    rescue Timeout::Error, SocketError, Errno::ECONNREFUSED => e
      raise ConnectionError, e.message
    end

    def build_uri(path, query)
      normalized_path = "/#{path}".gsub(%r{/+}, "/")
      uri = URI.parse("#{@config.base_url}#{normalized_path}")

      if query && !query.empty?
        clean = query.each_with_object({}) do |(k, v), memo|
          memo[k.to_s] = v.to_s unless v.nil?
        end
        uri.query = URI.encode_www_form(clean) unless clean.empty?
      end

      uri
    end

    def decode_body(body, content_type)
      return {} if body.nil? || body.empty?

      if content_type.downcase.include?("application/json")
        JSON.parse(body)
      else
        body
      end
    rescue JSON::ParserError
      body
    end

    def build_error(status, body)
      case status
      when 400 then ValidationError.new(body)
      when 401 then AuthenticationError.new(body)
      when 403 then PermissionError.new(body)
      when 404 then NotFoundError.new(body)
      else APIError.new(status, body)
      end
    end
  end
end

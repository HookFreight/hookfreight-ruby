# frozen_string_literal: true

module Hookfreight
  module Pagination
    MAX_APPS_LIMIT = 1000
    MAX_ENDPOINTS_LIMIT = 1000
    MAX_EVENTS_LIMIT = 50
    MAX_DELIVERIES_LIMIT = 1000

    module_function

    def clamp(params, max_limit)
      return nil if params.nil?

      out = params.dup

      if out.key?(:limit) || out.key?("limit")
        key = out.key?(:limit) ? :limit : "limit"
        limit = out[key].to_i
        limit = 1 if limit < 1
        limit = max_limit if limit > max_limit
        out[key] = limit
      end

      if out.key?(:offset) || out.key?("offset")
        key = out.key?(:offset) ? :offset : "offset"
        offset = out[key].to_i
        offset = 0 if offset.negative?
        out[key] = offset
      end

      out
    end
  end
end

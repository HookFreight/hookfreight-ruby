# frozen_string_literal: true

module Hookfreight
  module Services
    class Events
      def initialize(http)
        @http = http
      end

      def list(params = nil)
        unwrap(@http.get("/events", Pagination.clamp(params, Pagination::MAX_EVENTS_LIMIT)))
      end

      def get(event_id)
        unwrap(@http.get("/events/#{event_id}"))
      end

      def list_by_endpoint(endpoint_id, params = nil)
        unwrap(@http.get("/endpoints/#{endpoint_id}/events", Pagination.clamp(params, Pagination::MAX_EVENTS_LIMIT)))
      end

      def replay(event_id)
        @http.post("/events/#{event_id}/replay")
        nil
      end

      private

      def unwrap(payload)
        payload.is_a?(Hash) && payload.key?("data") ? payload["data"] : payload
      end
    end
  end
end

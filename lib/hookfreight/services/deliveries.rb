# frozen_string_literal: true

module Hookfreight
  module Services
    class Deliveries
      def initialize(http)
        @http = http
      end

      def list(params = nil)
        unwrap(@http.get("/deliveries", Pagination.clamp(params, Pagination::MAX_DELIVERIES_LIMIT)))
      end

      def list_by_event(event_id, params = nil)
        unwrap(@http.get("/events/#{event_id}/deliveries", Pagination.clamp(params, Pagination::MAX_DELIVERIES_LIMIT)))
      end

      def retry(delivery_id)
        @http.post("/deliveries/#{delivery_id}/retry")
        nil
      end

      def queue_stats
        unwrap(@http.get("/deliveries/queue/stats"))
      end

      private

      def unwrap(payload)
        payload.is_a?(Hash) && payload.key?("data") ? payload["data"] : payload
      end
    end
  end
end

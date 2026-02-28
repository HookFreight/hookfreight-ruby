# frozen_string_literal: true

module Hookfreight
  module Services
    class Endpoints
      def initialize(http)
        @http = http
      end

      def list(app_id, params = nil)
        unwrap(@http.get("/apps/#{app_id}/endpoints", Pagination.clamp(params, Pagination::MAX_ENDPOINTS_LIMIT)))
      end

      def create(params)
        unwrap(@http.post("/endpoints", params))
      end

      def get(endpoint_id)
        unwrap(@http.get("/endpoints/#{endpoint_id}"))
      end

      def update(endpoint_id, params)
        unwrap(@http.put("/endpoints/#{endpoint_id}", params))
      end

      def delete(endpoint_id)
        unwrap(@http.delete("/endpoints/#{endpoint_id}"))
      end

      private

      def unwrap(payload)
        payload.is_a?(Hash) && payload.key?("data") ? payload["data"] : payload
      end
    end
  end
end

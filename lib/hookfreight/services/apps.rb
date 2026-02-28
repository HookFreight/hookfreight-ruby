# frozen_string_literal: true

module Hookfreight
  module Services
    class Apps
      def initialize(http)
        @http = http
      end

      def list(params = nil)
        unwrap(@http.get("/apps", Pagination.clamp(params, Pagination::MAX_APPS_LIMIT)))
      end

      def create(params)
        unwrap(@http.post("/apps", params))
      end

      def get(app_id)
        unwrap(@http.get("/apps/#{app_id}"))
      end

      def update(app_id, params)
        unwrap(@http.put("/apps/#{app_id}", params))
      end

      def delete(app_id)
        unwrap(@http.delete("/apps/#{app_id}"))
      end

      private

      def unwrap(payload)
        payload.is_a?(Hash) && payload.key?("data") ? payload["data"] : payload
      end
    end
  end
end

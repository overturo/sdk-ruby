# frozen_string_literal: true

module Overturo
  module Resources
    module Protect
      class DataRequests < ApiResource
        include ApiOperations::Create
        include ApiOperations::Retrieve
        include ApiOperations::List

        RESOURCE_PATH = "/data_requests"
        # The API's envelope keys (DsarRequestEnvelope / DsarRequestList).
        OBJECT_KEY = "dsar_request"
        LIST_KEY = "dsar_requests"
      end
    end
  end
end

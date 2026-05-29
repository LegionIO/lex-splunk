# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module KeyValue
        module Runners
          module Collections
            include Legion::Extensions::Splunk::Helpers::Client

            def list_collections(owner:, app:, **opts)
              response = connection(**opts).get("/servicesNS/#{owner}/#{app}/storage/collections/config")
              normalize_response(response)
            end

            def create_collection(owner:, app:, name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post("/servicesNS/#{owner}/#{app}/storage/collections/config", params)
              normalize_response(response)
            end

            def get_collection(owner:, app:, collection:, **opts)
              response = connection(**opts).get("/servicesNS/#{owner}/#{app}/storage/collections/config/#{collection}")
              normalize_response(response)
            end

            def update_collection(owner:, app:, collection:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/servicesNS/#{owner}/#{app}/storage/collections/config/#{collection}", params)
              normalize_response(response)
            end

            def delete_collection(owner:, app:, collection:, **opts)
              response = connection(**opts).delete("/servicesNS/#{owner}/#{app}/storage/collections/config/#{collection}")
              normalize_response(response)
            end

            include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers, false) &&
                                                        Legion::Extensions::Helpers.const_defined?(:Lex, false)
          end
        end
      end
    end
  end
end

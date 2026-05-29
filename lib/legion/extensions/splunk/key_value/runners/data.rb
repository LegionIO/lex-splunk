# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module KeyValue
        module Runners
          module Data
            include Legion::Extensions::Splunk::Helpers::Client

            def list_records(owner:, app:, collection:, **opts)
              response = connection(**opts).get("/servicesNS/#{owner}/#{app}/storage/collections/data/#{collection}")
              normalize_response(response)
            end

            def create_record(owner:, app:, collection:, data:, **opts)
              response = connection(**opts).post(
                "/servicesNS/#{owner}/#{app}/storage/collections/data/#{collection}", data
              )
              normalize_response(response)
            end

            def get_record(owner:, app:, collection:, id:, **opts)
              response = connection(**opts).get(
                "/servicesNS/#{owner}/#{app}/storage/collections/data/#{collection}/#{id}"
              )
              normalize_response(response)
            end

            def update_record(owner:, app:, collection:, id:, data:, **opts)
              response = connection(**opts).post(
                "/servicesNS/#{owner}/#{app}/storage/collections/data/#{collection}/#{id}", data
              )
              normalize_response(response)
            end

            def delete_record(owner:, app:, collection:, id:, **opts)
              response = connection(**opts).delete(
                "/servicesNS/#{owner}/#{app}/storage/collections/data/#{collection}/#{id}"
              )
              normalize_response(response)
            end

            def delete_all_records(owner:, app:, collection:, **opts)
              response = connection(**opts).delete(
                "/servicesNS/#{owner}/#{app}/storage/collections/data/#{collection}"
              )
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

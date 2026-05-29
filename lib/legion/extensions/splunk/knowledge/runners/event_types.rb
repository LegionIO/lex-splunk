# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Knowledge
        module Runners
          module EventTypes
            include Legion::Extensions::Splunk::Helpers::Client

            def list_event_types(**opts)
              response = connection(**opts).get('/services/saved/eventtypes')
              normalize_response(response)
            end

            def create_event_type(name:, search:, **opts)
              params = { name: name, search: search }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).post('/services/saved/eventtypes', params)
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

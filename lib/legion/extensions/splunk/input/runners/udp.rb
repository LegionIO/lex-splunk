# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Input
        module Runners
          module Udp
            include Legion::Extensions::Splunk::Helpers::Client

            def list_udp_inputs(**opts)
              response = connection(**opts).get('/services/data/inputs/udp')
              normalize_response(response)
            end

            def create_udp_input(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/data/inputs/udp', params)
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

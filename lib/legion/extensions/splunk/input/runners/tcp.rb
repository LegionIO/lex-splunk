# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Input
        module Runners
          module Tcp
            include Legion::Extensions::Splunk::Helpers::Client

            def list_tcp_raw_inputs(**opts)
              response = connection(**opts).get('/services/data/inputs/tcp/raw')
              normalize_response(response)
            end

            def create_tcp_raw_input(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/data/inputs/tcp/raw', params)
              normalize_response(response)
            end

            def list_tcp_cooked_inputs(**opts)
              response = connection(**opts).get('/services/data/inputs/tcp/cooked')
              normalize_response(response)
            end

            def create_tcp_cooked_input(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/data/inputs/tcp/cooked', params)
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

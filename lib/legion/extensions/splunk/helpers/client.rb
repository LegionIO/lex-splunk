# frozen_string_literal: true

require 'faraday'
require 'legion/extensions/splunk/helpers/credential'
require 'legion/extensions/splunk/helpers/response'

module Legion
  module Extensions
    module Splunk
      module Helpers
        module Client
          include Legion::Extensions::Splunk::Helpers::Credential
          include Legion::Extensions::Splunk::Helpers::Response

          def connection(host: nil, port: nil, scheme: nil, token: nil,
                         username: nil, password: nil, verify_ssl: nil, **)
            base = build_base_url(host: host, port: port, scheme: scheme)
            opts = resolve_credentials(token: token, username: username, password: password)
            ssl_opts = resolve_ssl(verify_ssl: verify_ssl)

            Faraday.new(url: base, ssl: ssl_opts) do |conn|
              conn.request :json
              conn.response :json, content_type: /\bjson$/
              conn.params[:output_mode] = 'json'

              if opts[:token]
                conn.headers['Authorization'] = "Bearer #{opts[:token]}"
              elsif opts[:username] && opts[:password]
                conn.request :authorization, :basic, opts[:username], opts[:password]
              end

              conn.adapter Faraday.default_adapter
            end
          end

          private

          def build_base_url(host: nil, port: nil, scheme: nil)
            h = host || splunk_setting(:host) || 'localhost'
            p = port || splunk_setting(:port) || 8089
            s = scheme || splunk_setting(:scheme) || 'https'
            "#{s}://#{h}:#{p}"
          end

          def resolve_ssl(verify_ssl: nil)
            verify = if verify_ssl.nil?
                       splunk_setting(:verify_ssl) != false
                     else
                       verify_ssl
                     end
            { verify: verify }
          end

          def splunk_setting(key)
            return nil unless defined?(Legion::Settings)

            Legion::Settings[:splunk]&.dig(key)
          rescue StandardError
            nil
          end
        end
      end
    end
  end
end

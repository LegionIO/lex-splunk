# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Helpers
        module Credential
          def resolve_credentials(token: nil, username: nil, password: nil)
            return { token: token } if token
            return { username: username, password: password } if username && password

            resolve_vault_token ||
              resolve_settings_token ||
              resolve_vault_basic ||
              resolve_settings_basic ||
              resolve_env_token ||
              resolve_env_basic ||
              {}
          end

          private

          def resolve_vault_token
            return nil unless defined?(Legion::Crypt)

            t = Legion::Crypt.get('splunk/token')
            t ? { token: t } : nil
          rescue StandardError
            nil
          end

          def resolve_settings_token
            t = splunk_setting(:token)
            t ? { token: t } : nil
          end

          def resolve_vault_basic
            return nil unless defined?(Legion::Crypt)

            u = Legion::Crypt.get('splunk/username')
            p = Legion::Crypt.get('splunk/password')
            u && p ? { username: u, password: p } : nil
          rescue StandardError
            nil
          end

          def resolve_settings_basic
            u = splunk_setting(:username)
            p = splunk_setting(:password)
            u && p ? { username: u, password: p } : nil
          end

          def resolve_env_token
            t = ENV['SPLUNK_TOKEN']
            t ? { token: t } : nil
          end

          def resolve_env_basic
            u = ENV['SPLUNK_USERNAME']
            p = ENV['SPLUNK_PASSWORD']
            u && p ? { username: u, password: p } : nil
          end
        end
      end
    end
  end
end

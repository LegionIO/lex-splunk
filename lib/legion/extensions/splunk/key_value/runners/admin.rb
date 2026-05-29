# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module KeyValue
        module Runners
          module Admin
            include Legion::Extensions::Splunk::Helpers::Client

            def create_backup(**opts)
              response = connection(**opts).post('/services/kvstore/backup/create')
              normalize_response(response)
            end

            def restore_backup(**opts)
              response = connection(**opts).post('/services/kvstore/backup/restore')
              normalize_response(response)
            end

            def toggle_maintenance(enable:, **opts)
              response = connection(**opts).post('/services/kvstore/control/maintenance', { enable: enable })
              normalize_response(response)
            end

            def get_kvstore_status(**opts)
              response = connection(**opts).get('/services/kvstore/status')
              normalize_response(response)
            end

            def start_migration(**opts)
              response = connection(**opts).post('/services/shcluster/captain/kvmigrate/start')
              normalize_response(response)
            end

            def get_migration_status(**opts)
              response = connection(**opts).get('/services/shcluster/captain/kvmigrate/status')
              normalize_response(response)
            end

            def stop_migration(**opts)
              response = connection(**opts).post('/services/shcluster/captain/kvmigrate/stop')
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

# lex-splunk

Legion Extension connecting LegionIO to Splunk Enterprise via its REST API. Provides runners for all 19 Splunk REST API categories through a nested modular architecture with a shared Faraday client.

## Architecture

```
Legion::Extensions::Splunk
├── Helpers/
│   ├── Client              # Shared Faraday connection builder (all runners use this)
│   ├── Credential          # 6-source credential chain (vault → settings → env)
│   └── Response            # Normalize Splunk entry/paging JSON to symbol-keyed hashes
├── Access/Runners/         # Authentication, Users, Roles
├── Application/Runners/    # Apps (install, update, delete)
├── Cluster/Runners/        # Config, Peers, Searchhead
├── Configuration/Runners/  # Conf file stanza CRUD
├── Deployment/Runners/     # Server, Client, Serverclass
├── FederatedSearch/Runners/ # Providers
├── Input/Runners/          # Monitor, Tcp, Udp, Scripted, HttpEventCollector, Ingest
├── Introspection/Runners/  # Server info/status
├── KeyValue/Runners/       # Collections, Data (record CRUD), Admin (backup/restore)
├── Knowledge/Runners/      # SavedSearches, EventTypes, FieldExtractions, Tags, Lookups
├── License/Runners/        # License pools, stacks, messages, usage
├── Metrics/Runners/        # Catalog (metrics/dimensions), Rollup policies
├── Output/Runners/         # TcpDefault, TcpGroup, TcpServer
├── Search/Runners/         # Jobs, Results (export/events/preview), Parser, Alerts
├── Spl2/Runners/           # Modules, Datasets, Dispatch, Convert
├── System/Runners/         # Messages, ServerControl, Logger, Settings
├── Topology/Runners/       # Distributed search peers
├── WorkloadManagement/Runners/ # Pools, Rules, Categories
└── Client                  # Top-level class including all runners
```

## Key Design Decisions

- **Shared client**: Single `Helpers::Client` module included by all runners — connection setup, auth, SSL in one place
- **Credential chain**: vault token → settings token → vault basic → settings basic → env token → env basic
- **Base URL**: `https://localhost:8089` default, configurable via `Legion::Settings[:splunk]`
- **SSL**: Splunk management port uses self-signed certs — `verify_ssl: false` option available
- **Response format**: All requests set `output_mode=json`; responses normalized via `Helpers::Response`
- **Namespace paths**: KV store endpoints accept `owner:` and `app:` kwargs for `/servicesNS/` paths
- **No actors yet**: Pure runner modules for on-demand API calls; actors planned as follow-up
- **Depends on**: faraday (>= 2.0), legion-settings, legion-logging, legion-cache, legion-crypt, legion-json, legion-transport

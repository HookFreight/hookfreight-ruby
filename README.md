# hookfreight-ruby

Official Ruby SDK for [HookFreight](https://hookfreight.com).

## Installation

```bash
gem install hookfreight
```

## Quick Start

```ruby
require "hookfreight"

client = Hookfreight::Client.new(
  config: Hookfreight::Config.new(api_key: "hf_sk_...")
)

deliveries = client.deliveries.list("limit" => 10)
puts deliveries
```

## Features

- Apps: list/create/get/update/delete
- Endpoints: list/create/get/update/delete
- Events: list/get/list_by_endpoint/replay
- Deliveries: list/list_by_event/retry/queue_stats
- HookFreight Cloud and self-hosted usage
- API and network error classes

## License

Apache-2.0

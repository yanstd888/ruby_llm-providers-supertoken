# ruby_llm-providers-supertoken

A [RubyLLM](https://rubyllm.com) provider gem for
[SUPERTOKEN](https://supertoken.id) — a **prepaid AI API credits** service.
One OpenAI-compatible API key, credits bought once and spent across the
models in its catalog.

> Not a cryptocurrency. Not the SuperTokens authentication product.
> Disclosure: this gem is maintained by the SUPERTOKEN operator.

## Installation

Add to your Gemfile:

```ruby
gem "ruby_llm-providers-supertoken", require: "ruby_llm/providers/supertoken"
```

Then:

```bash
bundle install
```

## Configuration

Get an API key at [supertoken.id](https://supertoken.id) and configure
RubyLLM (for example in `config/initializers/ruby_llm.rb` on Rails):

```ruby
require "ruby_llm/providers/supertoken"

RubyLLM.configure do |config|
  config.supertoken_api_key = ENV.fetch("SUPERTOKEN_API_KEY")
  # Optional: override only if you route through a proxy.
  # config.supertoken_api_base = ENV.fetch("SUPERTOKEN_API_BASE", "https://api.supertoken.id/v1")
end
```

The default API base is `https://api.supertoken.id/v1` (note the `/v1`).

## Usage

Model ids come from the SUPERTOKEN catalog; pass the exact id shown there:

```ruby
chat = RubyLLM.chat(model: "supertoken/glm-5.3-flash", provider: :supertoken)
response = chat.ask "Write a haiku about prepaid API credits."
puts response.content
```

The provider registers itself as `:supertoken` and reuses RubyLLM's
built-in OpenAI Chat Completions protocol, so the usual RubyLLM chat API
applies.

## Limitations

- This gem does not bundle a model catalog. Model ids are accepted as
  given and validated by the SUPERTOKEN API, not by RubyLLM's registry.
- Capabilities depend on the model you pick. This gem makes no claim that
  every catalog model supports tools, vision, structured output, or any
  other specific feature — check the model in the SUPERTOKEN catalog and
  test before relying on a feature in production.
- Credits are prepaid: when the balance runs out, requests are rejected
  until you top up at supertoken.id.

## Development

```bash
bundle install
bundle exec rspec
```

The specs in this repo are offline (registration and configuration only).
Before a release, also run a live smoke test with a real
`SUPERTOKEN_API_KEY` against a catalog model and record the result in the
release notes.

## License

MIT. See [LICENSE](LICENSE).

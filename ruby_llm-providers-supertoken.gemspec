# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "ruby_llm-providers-supertoken"
  # Keep in sync with RubyLLM::Providers::SuperToken::VERSION in
  # lib/ruby_llm/providers/supertoken.rb.
  spec.version = "0.1.0"
  spec.authors = ["Muhammad Dian"]
  spec.summary = "RubyLLM provider for SUPERTOKEN, a prepaid AI API credits service (not crypto, not SuperTokens auth)"
  spec.description = "Adds SUPERTOKEN (https://supertoken.id) as a RubyLLM provider. " \
                     "SUPERTOKEN sells prepaid AI API credits behind one OpenAI-compatible " \
                     "endpoint (https://api.supertoken.id/v1); buy credits once and spend " \
                     "them across the model catalog with a single API key. It is not a " \
                     "cryptocurrency and is unrelated to the SuperTokens authentication product."
  spec.homepage = "https://supertoken.id"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => "https://github.com/yanstd888/ruby_llm-providers-supertoken",
    "changelog_uri" => "https://github.com/yanstd888/ruby_llm-providers-supertoken/releases",
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir[
    "lib/**/*.rb",
    "README.md",
    "LICENSE",
    "CHANGELOG.md"
  ]
  spec.require_paths = ["lib"]

  spec.add_dependency "ruby_llm", ">= 2.0", "< 3.0"
end

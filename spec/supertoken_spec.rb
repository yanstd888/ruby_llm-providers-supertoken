# frozen_string_literal: true

require "spec_helper"

# Offline specs only: registration, configuration surface and defaults.
# Live contract specs (recorded against the real API with a real key)
# must be added before the first release; see PR.md in the draft folder.
RSpec.describe RubyLLM::Providers::SuperToken do
  it "registers itself as :supertoken" do
    expect(RubyLLM::Provider.providers).to include(supertoken: described_class)
  end

  it "exposes its configuration options" do
    expect(described_class.configuration_options)
      .to eq(%i[supertoken_api_key supertoken_api_base])
    expect(described_class.configuration_requirements)
      .to eq(%i[supertoken_api_key])
  end

  it "defaults the API base to the SUPERTOKEN v1 endpoint" do
    RubyLLM.configure { |config| config.supertoken_api_key = "test-key" }

    provider = described_class.new(RubyLLM.config)

    expect(provider.api_base).to eq("https://api.supertoken.id/v1")
    expect(provider.headers).to eq("Authorization" => "Bearer test-key")
  end

  it "accepts catalog model ids without a bundled registry" do
    expect(described_class.assume_models_exist?).to be(true)
  end
end

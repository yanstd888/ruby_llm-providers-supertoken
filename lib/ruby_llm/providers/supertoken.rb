# frozen_string_literal: true

require "ruby_llm"

module RubyLLM
  module Providers
    # SUPERTOKEN (https://supertoken.id) is a prepaid AI API credits
    # service with an OpenAI-compatible Chat Completions endpoint.
    # It is not a cryptocurrency, and it is not the SuperTokens auth
    # product. Disclosure: this gem is maintained by the SUPERTOKEN
    # operator.
    #
    # The provider reuses RubyLLM's built-in Chat Completions protocol;
    # only the host, auth header and configuration are SUPERTOKEN's.
    # Model ids come from the SUPERTOKEN catalog (for example
    # "supertoken/glm-5.3-flash") and are not bundled in a registry file, so
    # the provider assumes model ids exist instead of validating them
    # against a catalog this gem cannot keep current. That assumption
    # says nothing about a model's capabilities: only use features
    # (tools, vision, structured output, ...) that the model you pick
    # actually supports.
    class SuperToken < Provider
      VERSION = "0.1.0"

      protocol :chat_completions, Protocols::ChatCompletions

      def api_base
        @config.supertoken_api_base || "https://api.supertoken.id/v1"
      end

      def headers
        { "Authorization" => "Bearer #{@config.supertoken_api_key}" }
      end

      class << self
        def configuration_options
          %i[supertoken_api_key supertoken_api_base]
        end

        def configuration_requirements
          %i[supertoken_api_key]
        end

        # Catalog ids change faster than gem releases; accept the id
        # the user passes and let the API reject unknown ones.
        def assume_models_exist?
          true
        end
      end
    end
  end
end

RubyLLM::Provider.register :supertoken, RubyLLM::Providers::SuperToken

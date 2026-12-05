# frozen_string_literal: true

module Overturo
  module Resources
    module Agree
      class Agreements < ApiResource
        include ApiOperations::Retrieve
        include ApiOperations::List

        RESOURCE_PATH = "/agreements"
        OBJECT_KEY = "agreement"
        LIST_KEY = "agreements"

        collection_action :propose, method: :post
        custom_action :counter, method: :post
        custom_action :accept, method: :post

        # Make an agreement and send it for signature in one call: title,
        # text, terms, signers (by address, with their names), what they
        # prove, a deadline, a quorum. Each signer is emailed the way to sign
        # unless tell_signers is false. Your server's credential only: an
        # application's key or an account's token, never a publishable key.
        collection_action :send_for_signature, method: :post
        # Send an agreement your organisation already made. A signer already
        # asked is not asked again.
        custom_action :send_existing_for_signature, method: :post, path: "send_for_signature"
      end
    end
  end
end

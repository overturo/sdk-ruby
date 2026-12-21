# frozen_string_literal: true

require "cgi"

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
        #
        # A signer may carry right_of_withdrawal: whether they may withdraw
        # from the contract, for every signer or for none.
        collection_action :send_for_signature, method: :post
        # Send an agreement your organisation already made. A signer already
        # asked is not asked again. rights_of_withdrawal says the same of each
        # signer, by their reference.
        custom_action :send_existing_for_signature, method: :post, path: "send_for_signature"

        declare_endpoint :post, "<resource>/{id}/signers/{reference}/delivery"

        # Say on which day a signer's goods were delivered: their days to
        # withdraw are counted from it, and they are told by email. Answers
        # the signer's reference and right of withdrawal, with the last day.
        def record_delivery(id, reference, delivered_on:)
          raise ArgumentError, "id is required" if id.to_s.empty?
          raise ArgumentError, "reference is required" if reference.to_s.empty?

          path = "#{resource_path}/#{CGI.escape(id.to_s)}/signers/#{CGI.escape(reference.to_s)}/delivery"
          unwrap(http_client.post(path, body: { delivered_on: delivered_on.to_s }), "signer")
        end
      end
    end
  end
end

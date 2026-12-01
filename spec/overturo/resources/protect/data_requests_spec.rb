# frozen_string_literal: true

require "spec_helper"

# A person's data rights requests, on the recorded API exchanges: the
# published flat shape, to an application that holds a record about them.
RSpec.describe Overturo::Resources::Protect::DataRequests do
  let(:client) { test_client }
  let(:data_requests) { client.protect.data_requests }
  let(:create_params) { ApiCorpus.request("DataRequests_create")["body"] }

  describe "#create" do
    it "creates a data request, sending the payload the API accepted" do
      stub = ApiCorpus.stub!("DataRequests_create", with_body: true)

      result = data_requests.create(create_params)
      expect(stub).to have_been_requested
      expect(result.id).to eq("<PREFIX_ID:2>")
      expect(result.dsar_type).to eq("access")
      expect(result.status).to eq("pending")
      expect(result.origin).to eq("api")
    end
  end

  describe "#retrieve" do
    it "retrieves a data request" do
      ApiCorpus.stub!("DataRequests_show")

      result = data_requests.retrieve("dr_1")
      expect(result.id).to eq("<PREFIX_ID:1>")
      expect(result.application_id).to eq("<PREFIX_ID:2>")
    end
  end

  describe "#list" do
    it "lists the person's data requests" do
      ApiCorpus.stub!("DataRequests_index")

      result = data_requests.list
      expect(result).to be_a(Overturo::ListObject)
      expect(result.data.size).to eq(1)
      expect(result.data.first.id).to eq("<PREFIX_ID:1>")
    end
  end
end

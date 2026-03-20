require "spec_helper"
require "support/github_client"

RSpec.describe "GitHub Repo API" do
  let(:client) { GithubClient.new }

  # ✅ Happy Path
  describe "GET /repos/octocat/Hello-World" do
    let(:response) { client.get_repo("octocat", "Hello-World") }

    it "returns status 200" do
      expect(response[:status]).to eq(200)
    end

    it "returns correct repository fields" do
      body = response[:body]
      expect(body["name"]).to eq("Hello-World")
      expect(body["full_name"]).to eq("octocat/Hello-World")
      expect(body["owner"]["login"]).to eq("octocat")
      expect(body["private"]).to eq(false)
      expect(body["id"]).to be_a(Integer)
    end

    it "returns JSON content-type header" do
      expect(response[:headers]["content-type"]).to include("application/json")
    end
  end

  # ❌ Negative Case 1：不存在的 repo
  describe "GET /repos/octocat/this-repo-does-not-exist" do
    let(:response) { client.get_repo("octocat", "this-repo-does-not-exist") }

    it "returns status 404" do
      expect(response[:status]).to eq(404)
    end

    it "returns error message in body" do
      expect(response[:body]["message"]).to eq("Not Found")
      expect(response[:body]["documentation_url"]).to be_a(String)
    end
  end

  # ❌ Negative Case 2：不存在的 user
  describe "GET /repos/nonexistent-user-xyz-000/repo" do
    let(:response) { client.get_repo("nonexistent-user-xyz-000", "repo") }

    it "returns status 404" do
      expect(response[:status]).to eq(404)
    end

    it "returns Not Found message" do
      expect(response[:body]["message"]).to eq("Not Found")
    end
  end
end
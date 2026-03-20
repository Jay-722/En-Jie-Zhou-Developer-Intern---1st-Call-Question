require "faraday"
require "json"

class GithubClient
  BASE_URL = "https://api.github.com"

  def initialize
    @conn = Faraday.new(url: BASE_URL) do |f|
      f.headers["Accept"] = "application/vnd.github+json"
      f.headers["User-Agent"] = "rspec-api-test"
      f.options.timeout = 10
    end
  end

  def get_repo(owner, repo)
    response = @conn.get("/repos/#{owner}/#{repo}")
    {
      status: response.status,
      body: JSON.parse(response.body),
      headers: response.headers
    }
  rescue Faraday::TimeoutError => e
    raise "Request timed out: #{e.message}"
  end
end
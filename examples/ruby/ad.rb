# Guloggratis Ad API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby ad.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/guloggratis/ad")
uri.query = URI.encode_www_form('query' => 'https://www.guloggratis.dk/annonce/135c9ca3-cdee-4d2c-a735-dfe16ed02ba4/engwe-n1-pro-carbonstel-centermotor-kun-lidt-brugt')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))

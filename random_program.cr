# Sample Crystal program that demonstrates usage of external shards
require "http/client"
require "json"

# Example: Simple HTTP request using the HTTP client (part of standard library)
puts "Hello, Crystal with Shards!"

# Example: Using JSON parsing (part of standard library)
data = {"name" => "Crystal", "version" => "1.0.0", "features" => ["fast", "type-safe", "fun"]}
puts "Sample JSON: #{data.to_json}"

# Example: Simple HTTP client usage (part of standard library)
begin
  response = HTTP::Client.get("https://httpbin.org/json")
  puts "Status: #{response.status_code}"
  puts "Response: #{response.body}"
rescue e
  puts "HTTP request failed: #{e.message}"
end

# A simple class to demonstrate Crystal syntax
class Greeter
  def initialize(@name : String)
  end

  def greet
    "Hello, #{@name}!"
  end
end

greeter = Greeter.new("Crystal Developer")
puts greeter.greet
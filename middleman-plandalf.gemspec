Gem::Specification.new do |s|
  s.name = "middleman-plandalf"
  s.version = "1.0.0"
  s.authors = ["Plandalf"]
  s.email = "hello@plandalf.com"
  s.homepage = "https://github.com/plandalf/middleman-plandalf"
  s.summary = "Buy buttons, inline Checkouts and Deadline timers for Middleman"
  s.license = "MIT"
  s.files = Dir["lib/*.rb"] + %w[README.md LICENSE CHANGELOG.md logo.png]
  s.required_ruby_version = ">= 3.4"
  s.add_dependency "middleman", "~> 4.6", ">= 4.6.3"
end

require_relative "lib/storyteller/version"
Gem::Specification.new do |spec|
  spec.name = "storyteller"
  spec.version = Storyteller::VERSION
  spec.authors = ["meleneth"]
  spec.summary = "Deterministic structural and temporal Git history analysis"
  spec.homepage = "https://github.com/meleneth/storyteller"
  spec.required_ruby_version = ">= 3.1"
  spec.files = Dir["lib/**/*.rb", "exe/*", "README.md"]
  spec.bindir = "exe"
  spec.executables = ["storyteller"]
  spec.require_paths = ["lib"]
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.13"
  spec.add_development_dependency "simplecov", "~> 0.22"
end

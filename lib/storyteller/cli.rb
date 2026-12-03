require "optparse"
require "json"

module Storyteller
  class CLI
    COMMANDS = {
      "index" => ["RANGE", 1, "Index structural changes"],
      "heatmap" => ["RANGE", 1, "Show change intensity"],
      "episodes" => ["RANGE", 1, "Identify construction episodes"],
      "overlap" => ["COMMIT COMMIT", 2, "Compare changed entities"],
      "trace" => ["SYMBOL", 1, "Trace an entity"],
      "survival" => ["RANGE", 1, "Measure surviving changes"],
      "plan" => ["RANGE", 1, "Create a curation plan"],
      "apply" => ["PLAN", 1, "Construct a verified candidate"],
      "verify" => ["SOURCE CANDIDATE", 2, "Verify candidate history"]
    }.freeze

    def initialize(out: $stdout, err: $stderr)
      @out = out
      @err = err
    end

    def run(argv)
      args = argv.dup
      @json = false
      parser = OptionParser.new do |options|
        options.banner = "Usage: storyteller COMMAND [OPTIONS] ARGUMENTS"
        COMMANDS.each { |name, (usage, _, description)| options.separator "  #{name} #{usage}  - #{description}" }
        options.on("--json", "Machine-readable output") { @json = true }
        options.on("-h", "--help", "Show help") { @out.puts options; return 0 }
        options.on("--version", "Show version") { @out.puts VERSION; return 0 }
      end
      parser.permute!(args)
      command = args.shift
      return usage_error("A command is required") unless command
      return usage_error("Unknown command: #{command}") unless COMMANDS.key?(command)

      usage, arity, = COMMANDS.fetch(command)
      return usage_error("Usage: storyteller #{command} #{usage}") unless args.length == arity

      # No operations are enabled until the test runner and command contracts exist.
      @err.puts(@json ? JSON.generate(error: "not_implemented", command: command) : "#{command}: not implemented")
      1
    rescue OptionParser::ParseError => error
      usage_error(error.message)
    end

    private

    def usage_error(message)
      @err.puts(@json ? JSON.generate(error: "usage", message: message) : message)
      2
    end
  end
end

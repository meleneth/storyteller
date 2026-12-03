RSpec.describe Storyteller::CLI do
  let(:out) { StringIO.new }
  let(:err) { StringIO.new }
  subject(:cli) { described_class.new(out: out, err: err) }

  it "displays help and lists commands" do
    expect(cli.run(["--help"])).to eq(0)
    described_class::COMMANDS.each_key { |name| expect(out.string).to include(name) }
  end

  it "displays the gem version" do
    expect(cli.run(["--version"])).to eq(0)
    expect(out.string.strip).to eq(Storyteller::VERSION)
  end

  [[], ["bogus"], ["index"], ["index", "HEAD", "extra"], ["--bogus"]].each do |args|
    it "rejects invalid arguments #{args.inspect}" do
      expect(cli.run(args)).to eq(2)
      expect(err.string).not_to be_empty
    end
  end

  it "returns JSON usage errors when requested" do
    expect(cli.run(["--json", "bogus"])).to eq(2)
    expect(JSON.parse(err.string).fetch("error")).to eq("usage")
  end

  it "does not modify the caller's argument array" do
    args = ["index", "HEAD"]
    cli.run(args)
    expect(args).to eq(["index", "HEAD"])
  end

  # Deliberately red behavioral contracts, not pending examples.
  # Concrete fixtures and output schemas must be completed with each command.
  {
    "index" => ["HEAD~1..HEAD"],
    "heatmap" => ["HEAD~1..HEAD"],
    "episodes" => ["HEAD~1..HEAD"],
    "overlap" => ["HEAD~1", "HEAD"],
    "trace" => ["Example#value"],
    "survival" => ["HEAD~1..HEAD"],
    "plan" => ["HEAD~1..HEAD"],
    "apply" => ["plan.json"],
    "verify" => ["HEAD", "HEAD"]
  }.each do |command, args|
    it "implements the #{command} command contract" do
      expect(cli.run([command, "--json", *args])).not_to eq(1),
        "Replace this scaffold with a fixture-backed behavioral contract for #{command}"
    end
  end
end

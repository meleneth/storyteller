RSpec.describe Storyteller::Eligibility do
  let(:revision) { "abc123" }
  let(:passing) { { revision: revision, executed: 1, failures: 0, exit_status: 0 } }

  it "accepts a tested current revision" do
    expect(described_class.allowed?(revision: revision, evidence: passing)).to be(true)
  end

  [nil, {}, { executed: 0 }, { failures: 1 }, { exit_status: 1 },
   { revision: "other" }, { executed: nil }, { failures: nil }].each do |override|
    it "denies absent or invalid evidence #{override.inspect}" do
      evidence = override.nil? || override.empty? ? override : passing.merge(override)
      expect(described_class.allowed?(revision: revision, evidence: evidence)).to be(false)
    end
  end
end

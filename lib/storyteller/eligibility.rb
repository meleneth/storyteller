module Storyteller
  # Evidence must be supplied by a trusted test runner; no runner exists yet.
  module Eligibility
    module_function

    def allowed?(revision:, evidence:)
      return false unless revision.is_a?(String) && !revision.empty?
      return false unless evidence.is_a?(Hash) && evidence[:revision] == revision

      count = evidence[:executed]
      count.is_a?(Integer) && count.positive? &&
        evidence[:failures].is_a?(Integer) && evidence[:failures].zero? &&
        evidence[:exit_status].is_a?(Integer) && evidence[:exit_status].zero?
    end
  end
end

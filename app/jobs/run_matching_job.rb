class RunMatchingJob < ApplicationJob
  queue_as :default

  def perform(cycle_id)
    cycle = MatchCycle.find(cycle_id)

    MatchingService.new(cycle).run
  end
end
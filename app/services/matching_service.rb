
class MatchingService
  def initialize(cycle)
    @cycle = cycle
  end

  def run
    puts("HAHAHA1")
    submissions = AvailabilitySubmission
      .includes(:topics)
      .where(match_cycle: @cycle)
      .shuffle

    matched_member_ids = Set.new

    submissions.each do |submission|
      next if matched_member_ids.include?(submission.member_id)

      candidate = find_candidate(
        submission,
        submissions,
        matched_member_ids
      )

      next unless candidate

      shared_topic = shared_topics(submission, candidate).first
      overlap_window = overlapping_time_window(submission, candidate)
      puts("ZEEEEEEEEEEEEEEEeEEEEEEEEEEEEEEEEE")
      Match.create!(
        match_cycle: @cycle,
        group: submission.group,
        member_one: submission.member,
        member_two: candidate.member,
        matched_topic: shared_topic,
        matched_time_window: "#{submission.available_from.to_s} – #{submission.available_until.to_s}"
      )
      puts("ZAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")

      MatchMailer
        .introduction_email(
          submission.member,
          candidate.member,
          shared_topic,
          overlap_window
        )
        .deliver_later

      matched_member_ids << submission.member_id
      matched_member_ids << candidate.member_id
    end
  rescue=>e 
    puts("error is #{e.inspect}")
  end

  private

  def overlapping_time_window(a, b)
    overlap_start = [a.available_from, b.available_from].max
    overlap_end   = [a.available_until, b.available_until].min

    return "No overlapping time found" if overlap_start >= overlap_end

    format_time = ->(time) { time.strftime("%A, %B %d at %I:%M %p") }
    "#{format_time.call(overlap_start)} – #{overlap_end.strftime("%A, %B %d at %I:%M %p")}"
  end

  def find_candidate(submission, submissions, matched_member_ids)
    submissions.find do |candidate|
      next if candidate.id == submission.id
      next if matched_member_ids.include?(candidate.member_id)
      next unless same_group?(submission, candidate)
      next unless overlapping_availability?(submission, candidate)
      next unless shared_topics(submission, candidate).any?
      next if recently_matched?(submission.member, candidate.member)
      true
    end
  end

  def same_group?(a, b)
    a.group_id == b.group_id
  end

  def overlapping_availability?(a, b)
    a.available_from < b.available_until && b.available_from < a.available_until
  end

  def shared_topics(a, b)
    a.topics & b.topics
  end

  def recently_matched?(member_one, member_two)
    Match.where(member_one: member_one, member_two: member_two)
         .or(
           Match.where(member_one: member_two,
                       member_two: member_one)
         )
         .where(created_at: 3.months.ago..Time.current)
         .exists?
  end
end
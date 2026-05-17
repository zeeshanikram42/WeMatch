class MatchMailer < ApplicationMailer
  default from: 'noreply@wematch.com'

  def introduction_email(member_one, member_two, topic, overlap_window)
    @member_one = member_one
    @member_two = member_two
    @topic = topic
    @overlap_window = overlap_window

    mail(
      to: [member_one.email, member_two.email],
      subject: 'You have a new WE Match connection – here’s a suggested time'
    )
  end
end
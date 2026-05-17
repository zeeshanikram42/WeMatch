class Match < ApplicationRecord
  belongs_to :match_cycle
  belongs_to :group

  belongs_to :member_one,
             class_name: 'Member'

  belongs_to :member_two,
             class_name: 'Member'

  belongs_to :matched_topic,
             class_name: 'Topic'
end
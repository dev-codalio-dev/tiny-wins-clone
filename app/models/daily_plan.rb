# frozen_string_literal: true

class DailyPlan < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  has_many :daily_micro_goals, dependent: :destroy

  validates :date, presence: true, uniqueness: { scope: :user_id, message: "one plan per user per date" }
  validate :goals_count_within_limit

  rhino_owner :organization
  rhino_references [ :user, :organization ]

  private

    def goals_count_within_limit
      # Implementation placeholder for custom validation
    end
end

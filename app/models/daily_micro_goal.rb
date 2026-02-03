# frozen_string_literal: true

class DailyMicroGoal < ApplicationRecord
  belongs_to :daily_plan
  belongs_to :user
  belongs_to :organization

  validates :content, presence: true, length: { maximum: 140 }

  rhino_owner :organization
  rhino_references [ :daily_plan, :user, :organization ]
end

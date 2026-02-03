# frozen_string_literal: true

class UserStat < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  validates :current_streak, presence: true
  validates :longest_streak, presence: true

  rhino_owner :organization
  rhino_references [ :user, :organization ]
end

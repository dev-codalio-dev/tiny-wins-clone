# frozen_string_literal: true

class ReminderSetting < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  validates :timezone, presence: true

  rhino_owner :organization
  rhino_references [ :user, :organization ]
end

# frozen_string_literal: true

FactoryBot.define do
  factory :reminder_setting do
    enabled { false }
    reminder_time { "2026-02-03 18:47:18" }
    timezone { "MyString" }
    days_of_week { "" }
    user { nil }
    organization { nil }
  end
end

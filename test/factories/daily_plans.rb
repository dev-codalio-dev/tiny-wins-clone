# frozen_string_literal: true

FactoryBot.define do
  factory :daily_plan do
    date { "2026-02-03" }
    all_completed { false }
    all_completed_at { "2026-02-03 18:46:12" }
    notes { "MyText" }
    user { nil }
    organization { nil }
  end
end

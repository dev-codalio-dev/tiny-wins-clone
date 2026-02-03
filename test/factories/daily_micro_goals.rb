# frozen_string_literal: true

FactoryBot.define do
  factory :daily_micro_goal do
    content { "MyString" }
    position { 1 }
    completed { false }
    completed_at { "2026-02-03 18:46:41" }
    daily_plan { nil }
    user { nil }
    organization { nil }
  end
end

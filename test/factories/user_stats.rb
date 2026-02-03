# frozen_string_literal: true

FactoryBot.define do
  factory :user_stat do
    current_streak { 1 }
    longest_streak { 1 }
    last_streak_date { "2026-02-03" }
    user { nil }
    organization { nil }
  end
end

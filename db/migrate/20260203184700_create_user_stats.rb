class CreateUserStats < ActiveRecord::Migration[7.2]
  def change
    create_table :user_stats do |t|
      t.integer :current_streak, default: 0, null: false
      t.integer :longest_streak, default: 0, null: false
      t.date :last_streak_date
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end

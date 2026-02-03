class CreateDailyPlans < ActiveRecord::Migration[7.2]
  def change
    create_table :daily_plans do |t|
      t.date :date, null: false
      t.boolean :all_completed, default: false, null: false
      t.datetime :all_completed_at
      t.text :notes
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
    add_index :daily_plans, [ :date, :user_id ], unique: true
  end
end

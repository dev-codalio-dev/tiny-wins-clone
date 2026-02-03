class CreateDailyMicroGoals < ActiveRecord::Migration[7.2]
  def change
    create_table :daily_micro_goals do |t|
      t.string :content, null: false
      t.integer :position
      t.boolean :completed, default: false, null: false
      t.datetime :completed_at
      t.references :daily_plan, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end

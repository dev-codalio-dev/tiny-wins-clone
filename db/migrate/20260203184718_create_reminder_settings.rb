class CreateReminderSettings < ActiveRecord::Migration[7.2]
  def change
    create_table :reminder_settings do |t|
      t.boolean :enabled, default: true, null: false
      t.time :reminder_time
      t.string :timezone
      t.json :days_of_week
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end

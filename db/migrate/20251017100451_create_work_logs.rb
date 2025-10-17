class CreateWorkLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :work_logs do |t|
      t.date :date
      t.float :hours
      t.string :note
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end

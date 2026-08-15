class AddColumnAndPositionToTasks < ActiveRecord::Migration[8.1]
  def change
    add_reference :tasks, :column, null: false, foreign_key: true
    add_column :tasks, :position, :integer
  end
end

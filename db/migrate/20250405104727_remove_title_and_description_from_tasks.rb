class RemoveTitleAndDescriptionFromTasks < ActiveRecord::Migration[8.0]
  def change
    remove_column :tasks, :title, :string
    remove_column :tasks, :description, :text
  end
end

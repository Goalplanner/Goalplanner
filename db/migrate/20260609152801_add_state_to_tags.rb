class AddStateToTags < ActiveRecord::Migration[7.2]
  def change
    add_column :tags, :state, :string
  end
end

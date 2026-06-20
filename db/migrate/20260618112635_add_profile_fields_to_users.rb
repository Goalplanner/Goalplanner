class AddProfileFieldsToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :position, :string
    add_column :users, :status, :string
  end
end

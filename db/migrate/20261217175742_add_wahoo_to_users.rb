class AddWahooToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :wahoo_user_id, :bigint
    add_column :users, :wahoo_access_token, :string
    add_column :users, :wahoo_refresh_token, :string
    add_column :users, :wahoo_token_expires_at, :datetime

    add_index :users, :wahoo_user_id, unique: true
  end
end

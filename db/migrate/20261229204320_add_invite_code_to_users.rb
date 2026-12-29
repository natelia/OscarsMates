class AddInviteCodeToUsers < ActiveRecord::Migration[8.1]
  def up
    add_column :users, :invite_code, :string

    User.reset_column_information
    User.find_each { |user| user.update_column(:invite_code, SecureRandom.base58(24)) }

    change_column_null :users, :invite_code, false
    add_index :users, :invite_code, unique: true
  end

  def down
    remove_index :users, :invite_code
    remove_column :users, :invite_code
  end
end

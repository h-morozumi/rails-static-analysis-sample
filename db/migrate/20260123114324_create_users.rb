class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      # Vulnerability: Storing password in plain text (Brakeman)
      # Should use password_digest with bcrypt
      t.string :password
      t.string :role
      t.text :bio

      t.timestamps
    end

    # Missing index on email - performance issue (Rails Best Practices)
    # Should add: add_index :users, :email, unique: true
  end
end

class CreateFeedbackMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :feedback_messages do |t|
      t.integer :kind, null: false
      t.string :email, null: false
      t.text :message, null: false
      t.references :user, null: true, foreign_key: { on_delete: :nullify }

      t.timestamps
    end
  end
end

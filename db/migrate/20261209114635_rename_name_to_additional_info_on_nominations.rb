class RenameNameToAdditionalInfoOnNominations < ActiveRecord::Migration[8.1]
  def change
    rename_column :nominations, :name, :additional_info
  end
end

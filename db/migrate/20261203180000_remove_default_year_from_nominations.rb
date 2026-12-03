class RemoveDefaultYearFromNominations < ActiveRecord::Migration[8.1]
  def change
    change_column_default :nominations, :year, from: 2025, to: nil
  end
end

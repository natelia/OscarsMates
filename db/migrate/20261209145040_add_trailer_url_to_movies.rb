class AddTrailerUrlToMovies < ActiveRecord::Migration[8.1]
  def change
    add_column :movies, :trailer_url, :string
  end
end

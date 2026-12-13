class MovieReviewsQuery
  def initialize(movie, viewer: nil)
    @movie = movie
    @viewer = viewer
  end

  def results
    relation = @movie.reviews.includes(user: { avatar_attachment: :blob })
    following_ids = @viewer ? @viewer.following_ids : []

    if following_ids.any?
      mates_first = Arel::Nodes::Case.new
                                     .when(Review.arel_table[:user_id].in(following_ids)).then(0)
                                     .else(1)
      relation = relation.order(mates_first)
    end

    relation.order(watched_on: :desc, id: :desc)
  end
end

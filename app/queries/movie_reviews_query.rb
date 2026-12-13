class MovieReviewsQuery
  def initialize(movie, viewer: nil, scope: :all)
    @movie = movie
    @viewer = viewer
    @scope = scope
  end

  def results
    relation = @movie.reviews.includes(user: { avatar_attachment: :blob })
    return relation.where(user_id: following_ids).order(watched_on: :desc, id: :desc) if mates_only?

    ordered_with_mates_first(relation)
  end

  private

  def mates_only?
    @scope == :mates && @viewer.present?
  end

  def following_ids
    @following_ids ||= @viewer ? @viewer.following_ids : []
  end

  def ordered_with_mates_first(relation)
    if following_ids.any?
      mates_first = Arel::Nodes::Case.new
                                     .when(Review.arel_table[:user_id].in(following_ids)).then(0)
                                     .else(1)
      relation = relation.order(mates_first)
    end
    relation.order(watched_on: :desc, id: :desc)
  end
end

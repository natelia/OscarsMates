# Writes which nominations a movie has for a list of categories.
#
#   change = SetNominations.new(movie)
#   change.apply(category_ids, year: 2027, names: { 12 => "Sean Penn\nBenicio del Toro" })
#   movie.valid?   # false when an award that names a person has nobody typed
#   change.save    # inside the transaction, after the movie was saved
#
# Each category becomes one nomination for that year, or one per typed line when
# the award names a person. A nomination that already exists keeps its year and
# takes the typed lines; a category missing from the list loses its nomination.
# `apply` only prepares all that in memory, so an invalid movie changes nothing.
class SetNominations
  def initialize(movie)
    @nominations = movie.nominations
  end

  def apply(category_ids, year:, names: {})
    category_ids = Array(category_ids).map(&:to_i).reject(&:zero?).uniq
    names = names.to_h.transform_keys(&:to_s)
    # Read the rows anew. The association may hold a stale copy from before.
    @nominations.reset
    current = @nominations.load
    @to_remove = current.reject { |nomination| category_ids.include?(nomination.category_id) }

    category_ids.each do |category_id|
      rows = current.select { |nomination| nomination.category_id == category_id }
      apply_lines(category_id, rows, nominee_lines(names[category_id.to_s]), year)
    end
  end

  def save
    Array(@to_remove).each(&:destroy!)
    @nominations.each do |nomination|
      nomination.save! if !nomination.destroyed? && nomination.changed?
    end
  end

  private

  # The rows that exist take the lines one by one and keep their year. Extra
  # lines become new nominations for that year; extra rows go. Nothing typed
  # leaves the rows alone, and a first row without a name is reported by the movie.
  def apply_lines(category_id, rows, lines, year)
    return if lines.empty? && rows.any?

    if lines.empty?
      @nominations.build(category_id: category_id, year: year)
      return
    end

    rows.each_with_index { |row, index| row.name = lines[index] }
    @to_remove.concat(rows[lines.size..]) if lines.size < rows.size
    (lines.size - rows.size).times do |extra|
      @nominations.build(category_id: category_id, year: year, name: lines[rows.size + extra])
    end
  end

  # One nominee per typed line, blank lines ignored.
  def nominee_lines(value)
    Array(value).flat_map { |entry| entry.to_s.lines.map(&:strip) }.compact_blank
  end
end

class Result < ApplicationRecord
  belongs_to :match
  belongs_to :winner, class_name: "Team", optional: true

  WIN_METHODS = %w[ regular_time extra_time penalties ].freeze

  validates :home_score, :away_score, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :win_method, inclusion: { in: WIN_METHODS }
  validates :source, inclusion: { in: %w[ manual import ] }
  validates :match_id, uniqueness: true

  after_commit :refresh_scores

  def decided?
    final? && winner.present?
  end

  private
    def refresh_scores
      Scorekeeper.refresh_all!
    end
end

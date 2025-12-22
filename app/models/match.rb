class Match < ApplicationRecord
  belongs_to :player_a, class_name: "Player"
  belongs_to :player_b, class_name: "Player"
  
  enum :result, { a_won: 0, b_won: 1, draw: 2 }

  validates :result, presence: true
  validate :players_must_be_different

  scope :a_wins, -> { where(result: results[:a_won]) }
  scope :b_wins, -> { where(result: results[:b_won]) }

  def winner
    return player_a if a_won?
    return player_b if b_won?
    nil
  end

  private

  def players_must_be_different
    errors.add(:base, "Players must be different") if player_a_id == player_b_id
  end
end

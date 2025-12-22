class Player < ApplicationRecord
  validates :name, presence: true, uniqueness: true

  has_many :matches_as_a, class_name: "Match", foreign_key: :player_a_id, dependent: :destroy
  has_many :matches_as_b, class_name: "Match", foreign_key: :player_b_id, dependent: :destroy

  def wins
    matches_as_a.a_wins.count +
      matches_as_b.b_wins.count
  end

  def losses
    matches_as_a.b_wins.count +
      matches_as_b.a_wins.count
  end
end

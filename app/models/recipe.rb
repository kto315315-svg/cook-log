class Recipe < ApplicationRecord
  belongs_to :user

  has_many :ingredients, -> { order(:position) }, dependent: :destroy
  has_many :steps,       -> { order(:position) }, dependent: :destroy

  accepts_nested_attributes_for :ingredients, allow_destroy: true, reject_if: :all_blank
  accepts_nested_attributes_for :steps,       allow_destroy: true, reject_if: :all_blank

  validates :name, presence: true
  validates :ease_rating,  inclusion: { in: 1..5 }, allow_nil: true
  validates :taste_rating, inclusion: { in: 1..5 }, allow_nil: true

  scope :favorited,   -> { where(favorited: true) }
  scope :by_ranking,  -> { where.not(ease_rating: nil).where.not(taste_rating: nil).order(Arel.sql("ease_rating + taste_rating DESC")) }
  scope :search,      ->(q) { where("name LIKE :q OR EXISTS (SELECT 1 FROM ingredients WHERE ingredients.recipe_id = recipes.id AND ingredients.name LIKE :q)", q: "%#{sanitize_sql_like(q)}%") }

  def toggle_favorite!
    update!(favorited: !favorited)
  end
end

class Ingredient < ApplicationRecord
  belongs_to :recipe

  UNITS = %w[g ml 個 適量].freeze

  validates :name,     presence: true
  validates :unit,     inclusion: { in: UNITS }, allow_blank: true
  validates :position, presence: true, numericality: { only_integer: true }
  validates :amount,   absence: true, if: -> { unit == "適量" }
end

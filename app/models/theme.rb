class Theme < ApplicationRecord
  has_many :posts, dependent: :destroy
  validates :name, presence: true
  scope :random_one, -> { order(Arel.sql('RANDOM()')).first }
end

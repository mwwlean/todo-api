class Column < ApplicationRecord
  belongs_to :board

  validates :name, presence: true
  validates :position, presence: true

  has_many :tasks, dependent: :destroy
end

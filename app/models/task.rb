class Task < ApplicationRecord
  belongs_to :column
  belongs_to :user, optional: true
  validates :title, presence: true
  validates :position, presence: true
end

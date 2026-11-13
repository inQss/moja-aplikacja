class Task < ApplicationRecord
  belongs_to :user, optional: true
  validates :title, presence: true, length: { maximum: 120 }
  validates :priority, inclusion: {
    in: %w[high medium low],
    message: "must be High, Medium or Low"
  }
end

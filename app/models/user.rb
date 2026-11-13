class User < ApplicationRecord
  attr_accessor :current_password
  has_many :tasks, dependent: :destroy
  validates :email_address, presence: true, uniqueness: true
  has_secure_password

  validates :password_confirmation, presence: true, if: -> { password.present? }
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end

class User < ApplicationRecord
  has_secure_password
  has_many :boards, dependent: :destroy

  validates :email, presence: true, uniqueness: true
end

class User < ApplicationRecord
  has_secure_password

  enum role: { customer: 0, admin: 1 }


   has_secure_password
  validates :login, presence: true, uniqueness: true
end

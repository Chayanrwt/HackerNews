class User < ApplicationRecord
  has_secure_password

  validates :username, 
             presence: true, 
             uniqueness: true,
             length: { minimum: 3},
             uniqueness: { case_sensitive: false }
  validates :password,
             length: { minimum: 8 }

  has_many :links, dependent: :destroy

  has_many :comments

  def owns_link?(link)
    self == link.user
  end
end

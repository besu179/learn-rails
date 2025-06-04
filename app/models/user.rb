class User < ApplicationRecord
  validates :name, presence: true, length: { maximum: 50 }
  validates :email, presence: true, length: { maximum: 255 },
                    format: { with: URI::MailTo::EMAIL_REGEXP,
                              message: "must be a valid email address" }, uniqueness: true

  has_secure_password
  validates :password, presence: true, length: { minimum: 6 }
end

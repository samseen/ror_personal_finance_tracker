class User < ApplicationRecord
  has_secure_password
  
  has_many :transactions, dependent: :destroy
  has_many :categories, dependent: :destroy
  
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }
  
  before_save :downcase_email
  
  private
  
  def downcase_email
    email.downcase!
  end
end



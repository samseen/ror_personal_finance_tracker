class Category < ApplicationRecord
  belongs_to :user
  
  has_many :transactions, dependent: :destroy
  
  validates :name, presence: true
  validates :color, presence: true
  validates :name, uniqueness: { scope: :user_id, case_sensitive: false }
  
  default_scope { order(:name) }
end



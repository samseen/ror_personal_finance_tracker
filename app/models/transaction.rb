class Transaction < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true
  
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :transaction_type, presence: true, inclusion: { in: %w[income expense] }
  validates :description, presence: true
  validates :date, presence: true
  
  scope :income, -> { where(transaction_type: 'income') }
  scope :expense, -> { where(transaction_type: 'expense') }
  scope :by_date_range, ->(start_date, end_date) { where(date: start_date..end_date) }
  
  default_scope { order(date: :desc, created_at: :desc) }
end



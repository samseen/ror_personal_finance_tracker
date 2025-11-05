class Api::V1::DashboardController < ApplicationController
  def stats
    start_date = params[:start_date] || 30.days.ago.beginning_of_day
    end_date = params[:end_date] || Date.today.end_of_day
    
    transactions = current_user.transactions.by_date_range(start_date, end_date)
    
    total_income = transactions.income.sum(:amount)
    total_expenses = transactions.expense.sum(:amount)
    balance = total_income - total_expenses
    
    expenses_by_category = transactions.expense
      .joins(:category)
      .group('categories.name', 'categories.color')
      .sum(:amount)
      .map { |key, amount| { category: key[0], color: key[1], amount: amount } }
    
    recent_transactions = current_user.transactions
      .includes(:category)
      .limit(5)
      .order(created_at: :desc)
    
    render json: {
      total_income: total_income,
      total_expenses: total_expenses,
      balance: balance,
      expenses_by_category: expenses_by_category,
      recent_transactions: recent_transactions.map do |t|
        {
          id: t.id,
          amount: t.amount,
          transaction_type: t.transaction_type,
          description: t.description,
          date: t.date,
          category: t.category ? { name: t.category.name, color: t.category.color } : nil
        }
      end
    }, status: :ok
  end
end



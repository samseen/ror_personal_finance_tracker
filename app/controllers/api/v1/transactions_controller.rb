class Api::V1::TransactionsController < ApplicationController
  def index
    transactions = current_user.transactions.includes(:category)
    
    if params[:start_date].present? && params[:end_date].present?
      transactions = transactions.by_date_range(params[:start_date], params[:end_date])
    end
    
    if params[:transaction_type].present?
      transactions = transactions.where(transaction_type: params[:transaction_type])
    end
    
    if params[:category_id].present?
      transactions = transactions.where(category_id: params[:category_id])
    end
    
    render json: transactions, include: :category, status: :ok
  end
  
  def show
    transaction = current_user.transactions.find(params[:id])
    render json: transaction, include: :category, status: :ok
  end
  
  def create
    transaction = current_user.transactions.build(transaction_params)
    
    if transaction.save
      render json: transaction, include: :category, status: :created
    else
      render json: { errors: transaction.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def update
    transaction = current_user.transactions.find(params[:id])
    
    if transaction.update(transaction_params)
      render json: transaction, include: :category, status: :ok
    else
      render json: { errors: transaction.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def destroy
    transaction = current_user.transactions.find(params[:id])
    transaction.destroy
    head :no_content
  end
  
  private
  
  def transaction_params
    params.require(:transaction).permit(:amount, :transaction_type, :description, :date, :category_id)
  end
end



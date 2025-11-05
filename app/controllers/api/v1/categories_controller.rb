class Api::V1::CategoriesController < ApplicationController
  def index
    categories = current_user.categories
    render json: categories, status: :ok
  end
  
  def create
    category = current_user.categories.build(category_params)
    
    if category.save
      render json: category, status: :created
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def update
    category = current_user.categories.find(params[:id])
    
    if category.update(category_params)
      render json: category, status: :ok
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def destroy
    category = current_user.categories.find(params[:id])
    category.destroy
    head :no_content
  end
  
  private
  
  def category_params
    params.require(:category).permit(:name, :color)
  end
end



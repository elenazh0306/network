class InterestsController < ApplicationController
  before_action :set_interest, only: [:show, :edit, :update, :destroy]

  def index
    @interests = Interest.all
  end

  def show
  end

  def new
    @interest = Interest.new
  end

  def create
    @interest = Interest.new(interest_params)
    if @interest.save
      redirect_to interest_path(@interest)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @interest.update(interest_params)
      redirect_to interest_path(@interest)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @interest.destroy
    redirect_to interests_path, status: :see_other
  end

  private

  def set_interest
    @interest = Interest.find(params[:id])
  end

  def interest_params
    params.require(:interest).permit(:title, :author, :pages)
  end

end

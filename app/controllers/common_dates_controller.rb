class CommonDatesController < ApplicationController
  before_action :set_common_date, only: [:show, :edit, :update, :destroy]

  def index
    @common_dates = CommonDate.all
  end

  def show
  end

  def new
    @common_date = CommonDate.new
  end

  def create
    @common_date = CommonDate.new(common_date_params)
    if @common_date.save
      redirect_to common_date_path(@common_date)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @common_date.update(common_date_params)
      redirect_to common_date_path(@common_date)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @common_date.destroy
    redirect_to common_dates_path, status: :see_other
  end

  private

  def set_common_date
    @common_date = CommonDate.find(params[:id])
  end

  def common_date_params
    params.require(:common_date).permit(:title, :author, :pages)
  end

end

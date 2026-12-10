class KittensController < ApplicationController
  def index
    @kittens = Kitten.all
  end

  def show
    @kitten = Kitten.find_by(id: params[:id])

    unless @kitten
      redirect_to kittens_path, alert: "Kitten not found"
    end
  end

  def new
    @kitten = Kitten.new
  end

  def edit
    @kitten = Kitten.find_by(id: params[:id])

    unless @kitten
      redirect_to kittens_path, alert: "Kitten not found"
    end
  end 

  def create
  end

  def update
  end

  def destroy
  end
end

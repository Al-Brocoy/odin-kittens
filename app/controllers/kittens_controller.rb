class KittensController < ApplicationController
  def index
    @kittens = Kitten.all

    respond_to do |format|
      format.html
      format.json { render :json => @kittens}
    end
  end

  def show
    @kitten = Kitten.find_by(id: params[:id])

    unless @kitten
      redirect_to kittens_path, alert: "Kitten not found"
    end

    respond_to do |format|
      format.html
      format.json { render :json => @kitten}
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
    @kitten = Kitten.new(kitten_params)

    if(@kitten.save)
      redirect_to @kitten
    else
      render :new, status: :unprocessable_entity
    end  
  end

  def update
    @kitten = Kitten.find_by( id: params[:id] )
    if @kitten.update(kitten_params)
      redirect_to @kitten, notice: "kitten updated successfully"
    else
      render :edit, status: :uprocessable_entity
    end
  end

  def destroy
    @kitten = Kitten.find(params[:id])
    @kitten.destroy

    redirect_to kittens_path, notice: "kitten with name #{@kitten.name} deleted successfully"
  end

  private

  def kitten_params
    params.expect(kitten: [:name, :age, :softness, :cuteness])
  end
end

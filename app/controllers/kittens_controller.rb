class KittensController < ApplicationController
  def index
    @kittens = Kitten.all
  end

  def show
  end

  def create
  end

  def update
  end

  def destroy
  end
end

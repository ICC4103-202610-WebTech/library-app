class BooksController < ApplicationController
  before_action :set_book, only: [:edit, :update]

  def index
    @books = Book.all
  end

  def show
    @book = Book.find(params[:id])
  end

  def new
    @book = Book.new()
  end

  def create
    # book = Book.new(title: params[:book][:title], publication_date: params[:book][:publication_date])
    book = Book.new(book_params)
    if book.save
      redirect_to books_path
      # redirect_to books_path(bookt)
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @book.update(book_params)
      redirect_to books_path
    else
      redirect_to edit_book_path(@book)
    end
  end

  private
  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :publication_date)
  end
end

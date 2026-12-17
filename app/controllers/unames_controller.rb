class UnamesController < ApplicationController
  before_action :set_uname, only: %i[ show edit update destroy ]

  # GET /unames or /unames.json
  def index
    @unames = Uname.all
  end

  # GET /unames/1 or /unames/1.json
  def show
  end

  # GET /unames/new
  def new
    @uname = Uname.new
  end

  # GET /unames/1/edit
  def edit
  end

  # POST /unames or /unames.json
  def create
    @uname = Uname.new(uname_params)

    respond_to do |format|
      if @uname.save
        format.html { redirect_to @uname, notice: "Uname was successfully created." }
        format.json { render :show, status: :created, location: @uname }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @uname.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /unames/1 or /unames/1.json
  def update
    respond_to do |format|
      if @uname.update(uname_params)
        format.html { redirect_to @uname, notice: "Uname was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @uname }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @uname.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /unames/1 or /unames/1.json
  def destroy
    @uname.destroy!

    respond_to do |format|
      format.html { redirect_to unames_path, notice: "Uname was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_uname
      @uname = Uname.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def uname_params
      params.expect(uname: [ :name, :content, :type, :comments ])
    end
end

class OccuiReflectsController < ApplicationController
  before_action :set_occui_reflect, only: %i[ show edit update destroy ]

  # GET /occui_reflects or /occui_reflects.json
  def index
    @occui_reflects = OccuiReflect.all
  end

  # GET /occui_reflects/1 or /occui_reflects/1.json
  def show
  end

  # GET /occui_reflects/new
  def new
    @occui_reflect = OccuiReflect.new
  end

  # GET /occui_reflects/1/edit
  def edit
  end

  # POST /occui_reflects or /occui_reflects.json
  def create
    @occui_reflect = OccuiReflect.new(occui_reflect_params)

    respond_to do |format|
      if @occui_reflect.save
        format.html { redirect_to @occui_reflect, notice: "Occui reflect was successfully created." }
        format.json { render :show, status: :created, location: @occui_reflect }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @occui_reflect.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /occui_reflects/1 or /occui_reflects/1.json
  def update
    respond_to do |format|
      if @occui_reflect.update(occui_reflect_params)
        format.html { redirect_to @occui_reflect, notice: "Occui reflect was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @occui_reflect }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @occui_reflect.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /occui_reflects/1 or /occui_reflects/1.json
  def destroy
    @occui_reflect.destroy!

    respond_to do |format|
      format.html { redirect_to occui_reflects_path, notice: "Occui reflect was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_occui_reflect
      @occui_reflect = OccuiReflect.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def occui_reflect_params
      params.expect(occui_reflect: [ :title, :description ])
    end
end

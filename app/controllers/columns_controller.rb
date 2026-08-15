class ColumnsController < ApplicationController
  before_action :set_column, only: %i[ show update destroy ]

  # GET /columns
  def index
    @columns = Column.all

    render json: @columns
  end

  # GET /columns/1
  def show
    render json: @column
  end

  # POST /columns
  def create
    @column = Column.new(column_params)

    if @column.save
      render json: @column, status: :created, location: @column
    else
      render json: @column.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /columns/1
  def update
    if @column.update(column_params)
      render json: @column
    else
      render json: @column.errors, status: :unprocessable_content
    end
  end

  # DELETE /columns/1
  def destroy
    @column.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_column
      @column = Column.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def column_params
      params.expect(column: [ :board_id, :name, :position ])
    end
end

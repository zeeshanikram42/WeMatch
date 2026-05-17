class MatchCyclesController < ApplicationController
  before_action :set_match_cycle, only: %i[ show edit update destroy ]

  # GET /match_cycles or /match_cycles.json
  def index
    @match_cycles = MatchCycle.all
  end

  # GET /match_cycles/1 or /match_cycles/1.json
  def show
  end

  # GET /match_cycles/new
  def new
    @match_cycle = MatchCycle.new
  end

  # GET /match_cycles/1/edit
  def edit
  end

  # POST /match_cycles or /match_cycles.json
  def create
    @match_cycle = MatchCycle.new(match_cycle_params)

    respond_to do |format|
      if @match_cycle.save
        format.html { redirect_to @match_cycle, notice: "Match cycle was successfully created." }
        format.json { render :show, status: :created, location: @match_cycle }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @match_cycle.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /match_cycles/1 or /match_cycles/1.json
  def update
    respond_to do |format|
      if @match_cycle.update(match_cycle_params)
        format.html { redirect_to @match_cycle, notice: "Match cycle was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @match_cycle }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @match_cycle.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /match_cycles/1 or /match_cycles/1.json
  def destroy
    @match_cycle.destroy!

    respond_to do |format|
      format.html { redirect_to match_cycles_path, notice: "Match cycle was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def run_matching
    @match_cycle = MatchCycle.find(params[:id])

    RunMatchingJob.perform_later(@match_cycle.id)

    redirect_to @match_cycle,
                notice: 'Matching job started.'
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_match_cycle
      @match_cycle = MatchCycle.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def match_cycle_params
      params.require(:match_cycle).permit(:starts_at, :ends_at)
    end
end

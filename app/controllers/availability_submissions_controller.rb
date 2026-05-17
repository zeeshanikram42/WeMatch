class AvailabilitySubmissionsController < ApplicationController
  def index
    @submissions = AvailabilitySubmission.all.includes(:member, :group, :match_cycle, :topics)
  end

  def show
    @submission = AvailabilitySubmission.find(params[:id])
  end

  def new
    @submission = AvailabilitySubmission.new
    @topics = Topic.all
  end

  def create
    @submission = AvailabilitySubmission.new(submission_params)
    @submission.submitted_at = Time.current

    if @submission.save
      redirect_to match_cycle_path(@submission.match_cycle),
                  notice: 'Submission saved successfully!'
    else
      @topics = Topic.where(active: true)
      render :new, status: :unprocessable_entity
    end
  end

  private

  # app/controllers/availability_submissions_controller.rb
  def submission_params
    params.require(:availability_submission).permit(
      :member_id,
      :group_id,
      :match_cycle_id,
      :available_from,
      :available_until,
      topic_ids: []
    )
  end
end
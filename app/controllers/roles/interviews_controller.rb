class Roles::InterviewsController < ApplicationController
  before_action :set_role
  before_action :set_interview, only: [:show, :edit, :update, :destroy]

  def index
    @interviews = @role.interviews.includes(:candidate)
  end

  def show
  end

  def new
    @interview = @role.interviews.build
    @interview.build_transcript
  end

  def create
    @interview = @role.interviews.build(interview_params)
    if @interview.save
      redirect_to role_interview_path(@role, @interview), notice: "Interview created."
    else
      @interview.build_transcript unless @interview.transcript
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @interview.build_transcript unless @interview.transcript
  end

  def update
    if @interview.update(interview_params)
      redirect_to role_interview_path(@role, @interview), notice: "Interview updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @interview.destroy
    redirect_to role_path(@role), notice: "Interview deleted."
  end

  private

  def set_role
    @role = Role.find(params[:role_id])
  end

  def set_interview
    @interview = @role.interviews.find(params[:id])
  end

  def interview_params
    params.require(:interview).permit(:date, :candidate_id, transcript_attributes: [:id, :body])
  end
end

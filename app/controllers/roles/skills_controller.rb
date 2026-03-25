class Roles::SkillsController < ApplicationController
  before_action :set_role
  before_action :set_skill, only: [:show, :edit, :update, :destroy]

  def index
    @skills = @role.skills
  end

  def show
  end

  def new
    @skill = @role.skills.build
  end

  def create
    @skill = @role.skills.build(skill_params)
    if @skill.save
      redirect_to role_skills_path(@role), notice: "Skill created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @skill.update(skill_params)
      redirect_to role_skills_path(@role), notice: "Skill updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @skill.destroy
    redirect_to role_skills_path(@role), notice: "Skill deleted."
  end

  private

  def set_role
    @role = Role.find(params[:role_id])
  end

  def set_skill
    @skill = @role.skills.find(params[:id])
  end

  def skill_params
    params.require(:skill).permit(:description)
  end
end

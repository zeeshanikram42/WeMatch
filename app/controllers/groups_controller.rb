class GroupsController < ApplicationController
  before_action :set_group, only: [:show, :edit, :update, :destroy, :members, :add_member, :remove_member]
  
  # GET /groups or /groups.json
  def index
    @groups = Group.all.includes(:members)
  end

  # GET /groups/1 or /groups/1.json
  def show
  end

  # GET /groups/new
  def new
    @group = Group.new
  end

  # GET /groups/1/edit
  def edit
  end
  

  # POST /groups or /groups.json
  def create
    @group = Group.new(group_params)

    respond_to do |format|
      if @group.save
        format.html { redirect_to @group, notice: "Group was successfully created." }
        format.json { render :show, status: :created, location: @group }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @group.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /groups/1 or /groups/1.json
  def update
    respond_to do |format|
      if @group.update(group_params)
        format.html { redirect_to @group, notice: "Group was successfully updated." }
        format.json { render :show, status: :ok, location: @group }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @group.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /groups/1 or /groups/1.json
  def destroy
    @group.destroy!

    respond_to do |format|
      format.html { redirect_to groups_path, notice: "Group was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def add_member
    @members = Member.where.not(id: @group.member_ids)
    @group_membership = GroupMembership.new
  end

  def add_member_to_group
    @group = Group.find(params[:id])
    @group_membership = @group.group_memberships.new(group_membership_params)
    
    if @group_membership.save
      redirect_to @group, notice: 'Member was successfully added to the group.'
    else
      redirect_to @group, alert: 'Could not add member to the group.'
    end
  end

  def remove_member
    membership = @group.group_memberships.find_by(member_id: params[:member_id])
    membership.destroy if membership
    
    redirect_to @group, notice: 'Member was removed from the group.'
  end

  def members
    @members = @group.members
    render json: @members.select(:id, :name)
  end

  private
    def set_group
      @group = Group.find(params[:id])
    end

    def group_params
      params.expect(group: [ :name, :description ])
    end

    def group_membership_params
      params.require(:group_membership).permit(:member_id)
    end
end
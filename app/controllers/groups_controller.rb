class GroupsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_group, only: %i[ show edit update destroy ]

  # GET /groups
  def index
    @groups = current_user.groups.all
  end

  # GET /groups/1
  def show
  end

  # GET /groups/new
  def new
    @group = current_user.groups.new
  end

  # GET /groups/1/edit
  def edit
  end

  # POST /groups
  def create
    @group = current_user.groups.new(group_params)
    @group.user = current_user

    if @group.save
      redirect_to @group, notice: 'Group was successfully created.'
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /groups/1
  def update
    if @group.update(group_params)
      redirect_to @group, notice: 'Group was successfully updated.', status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /groups/1
  def destroy
    @group.destroy!
    redirect_to groups_path, notice: 'Group was successfully destroyed.', status: :see_other
  end

  private

    # Only allow a list of trusted parameters through.
    def group_params
      params.expect(group: [ :name, :description ])
    end
end

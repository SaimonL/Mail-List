# frozen_string_literal: true

module ResourceLocator
  def find_user
    @user = User.find(params[:user_id] || params[:id])
  end

  def find_group
    @group = current_user.groups.find(params[:group_id] || params[:id])
  end
end

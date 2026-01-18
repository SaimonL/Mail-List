# frozen_string_literal: true

module ResourceLocator
  def find_user
    @user = User.find(params[:user_id] || params[:id])
  end

  def find_group
    @group = current_user.groups.find(params[:group_id] || params[:id])
  end

  def find_groups
    @groups = current_user.groups.by_name
  end

  def find_consented_email
    @consented_email = current_user.consented_emails.find(params[:consented_email_id] || params[:id])
  end

  def find_subscription
    @subscription = current_user.subscriptions.find(params[:subscription_id] || params[:id])
  end
end

class SubscriptionsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_groups, only: %i[ new create edit update ]
  before_action :find_subscription, only: %i[ show edit update add_email remove_email destroy ]

  # GET /subscriptions
  def index
    @subscriptions = current_user
                       .subscriptions
                       .by_name
                       .only(:id, :group_id, :name, :description, :consented_email_ids)
  end

  # GET /subscriptions/1
  def show
  end

  # GET /subscriptions/new
  def new
    @subscription = current_user.subscriptions.new
  end

  # GET /subscriptions/1/edit
  def edit
  end

  # POST /subscriptions
  def create
    @subscription = current_user.subscriptions.new(subscription_params)

    if @subscription.save
      redirect_to @subscription, notice: 'Subscription was successfully created.'
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /subscriptions/1
  def update
    if @subscription.update(subscription_params)
      redirect_to @subscription, notice: 'Subscription was successfully updated.', status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /subscriptions/1
  def destroy
    @subscription.destroy!
    redirect_to subscriptions_path, notice: 'Subscription was successfully destroyed.', status: :see_other
  end

  def add_email
    email = params[:email]

    if email.blank?
      redirect_to @subscription, alert: 'Please specify a valid email address.'
      return true
    end

    consented_email = current_user.consented_emails.find_or_create_by(email: email.downcase.strip)

    @subscription.consented_emails << consented_email
    @subscription.save

    redirect_to @subscription, notice: 'Email was added to Subscription successfully.'
  end

  def remove_email
    consented_email = current_user.consented_emails.find_by(id: params[:consented_email_id])

    if consented_email.blank?
      redirect_to @subscription, alert: 'Email was not found for this Subscription.'
      return true
    end

    @subscription.delete(consented_email)
    @subscription.save

    redirect_to @subscription, notice: 'Email was removed from Subscription successfully.'
  end

  private

    # Only allow a list of trusted parameters through.
    def subscription_params
      params.expect(subscription: [ :user_id, :group_id, :name, :description ])
    end

    def modify_email_params
      params.expect(subscription: [ :email ])
    end
end

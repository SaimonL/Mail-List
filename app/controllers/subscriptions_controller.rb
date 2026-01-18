class SubscriptionsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_groups, only: %i[ new create edit update ]
  before_action :find_subscription, only: %i[ show edit update destroy ]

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

  private

    # Only allow a list of trusted parameters through.
    def subscription_params
      params.expect(subscription: [ :user_id, :group_id, :name, :description ])
    end
end

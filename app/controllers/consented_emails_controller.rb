class ConsentedEmailsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_consented_email, only: %i[ show edit update destroy ]

  # GET /consented_emails
  def index
    @consented_emails = current_user.consented_emails.by_name.only(:id, :email, :unconsented_at)
  end

  # GET /consented_emails/1
  def show
  end

  # GET /consented_emails/new
  def new
    @consented_email = current_user.consented_emails.new
  end

  # GET /consented_emails/1/edit
  def edit
  end

  # POST /consented_emails
  def create
    @consented_email = current_user.consented_emails.new(consented_email_params)
    @consented_email.user = current_user

    if @consented_email.save
      redirect_to @consented_email, notice: 'Consented email was successfully created.'
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /consented_emails/1
  def update
    if @consented_email.update(consented_email_params)
      redirect_to @consented_email, notice: 'Consented email was successfully updated.', status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /consented_emails/1
  def destroy
    @consented_email.destroy!
    redirect_to consented_emails_path, notice: 'Consented email was successfully destroyed.', status: :see_other
  end

  private

    # Only allow a list of trusted parameters through.
    def consented_email_params
      params.expect(consented_email: [ :email, :unconsented_at ])
    end
end

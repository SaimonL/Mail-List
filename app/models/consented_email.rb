class ConsentedEmail
  include Mongoid::Document
  include Mongoid::Timestamps

  belongs_to :user

  field :email, type: String
  field :unconsented_at, type: Time

  # Index
  index({ email: 1 }, unique: false, background: true)
  index({ unconsented_at: 1 }, unique: false, background: true)

  validates :email,
            presence: true,
            uniqueness: { scope: :user_id, case_sensitive: false },
            format: { with: URI::MailTo::EMAIL_REGEXP, message: 'is not a valid email format' },
            length: { minimum: 5, maximum: 512 }

  scope :by_active, -> { where(unconsented_at: nil) }
  scope :by_name, -> { order(email: :asc) }

  before_save :normalize_email

  private

    def normalize_email
      self.email = email.downcase.strip
    end
end

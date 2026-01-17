class User
  include Mongoid::Document
  include Mongoid::Timestamps

  has_many :groups, dependent: :destroy
  has_many :consented_emails, dependent: :destroy
  has_many :subscriptions, dependent: :destroy

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable,
         :lockable, :timeoutable, :trackable

  field :first_name,         type: String
  field :last_name,          type: String

  ## Database authenticatable
  field :email,              type: String
  field :encrypted_password, type: String

  ## Recoverable
  field :reset_password_token,   type: String
  field :reset_password_sent_at, type: Time

  ## Rememberable
  field :remember_created_at, type: Time

  ## Trackable
  field :sign_in_count,      type: Integer, default: 0
  field :current_sign_in_at, type: Time
  field :last_sign_in_at,    type: Time
  field :current_sign_in_ip, type: String
  field :last_sign_in_ip,    type: String

  ## Confirmable
  field :confirmation_token,   type: String
  field :confirmed_at,         type: Time
  field :confirmation_sent_at, type: Time
  field :unconfirmed_email,    type: String

  ## Lockable
  field :failed_attempts, type: Integer, default: 0 # Only if lock strategy is :failed_attempts
  field :unlock_token,    type: String # Only if unlock strategy is :email or :both
  field :locked_at,       type: Time

  # Index
  index({ email: 1 }, unique: true)

  # Validations
  validates :first_name, presence: true, length: { maximum: 128 }
  validates :last_name, presence: true, uniqueness: { scope: :first_name }, length: { maximum: 128 }
  validates :email, presence: true, uniqueness: true, length: { minimum: 5, maximum: 512 }
  validates :encrypted_password, presence: true

  after_create :create_default_group

  private

    def create_default_group
      Group.create(user: self, name: 'Default')
    end
end

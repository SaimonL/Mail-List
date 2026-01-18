class Subscription
  include Mongoid::Document
  include Mongoid::Timestamps

  belongs_to :user
  belongs_to :group

  has_and_belongs_to_many :consented_emails

  field :name, type: String
  field :description, type: String

  index({ name: 1 }, unique: false)

  validates :user, presence: true
  validates :name,
            presence: true,
            uniqueness: { scope: :group_id },
            length: { maximum: 255 }

  validates :description, length: { maximum: 2048 }

  scope :by_name, -> { order(name: :asc) }

  def emails
    consented_emails.by_active.pluck(:email)
  end
end

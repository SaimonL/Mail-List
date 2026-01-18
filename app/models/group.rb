class Group
  include Mongoid::Document
  include Mongoid::Timestamps

  belongs_to :user

  has_many :subscriptions, dependent: :destroy

  field :name, type: String
  field :description, type: String

  validates :name,
            presence: true,
            uniqueness: { scope: :user_id },
            length: { minimum: 2, maximum: 128 }

  # Index
  index({ name: 1 }, unique: false)

  validates :description, length: { maximum: 1024 }

  scope :by_name, -> { order(name: :asc) }
end

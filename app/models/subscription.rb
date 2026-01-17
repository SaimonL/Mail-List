class Subscription
  include Mongoid::Document
  include Mongoid::Timestamps

  belongs_to :user
  belongs_to :group

  field :name, type: String
  field :description, type: String

  validates :user, presence: true

  validates :name,
            presence: true,
            uniqueness: { scope: :group_id },
            length: { maximum: 255 }

  validates :description,
            presence: true,
            length: { maximum: 2048 }
end

class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy

  # Friendships
  has_many :sent_requests,
           class_name: 'Friendship',
           foreign_key: 'user_id',
           dependent: :destroy

  has_many :received_requests,
           class_name: 'Friendship',
           foreign_key: 'friend_id',
           dependent: :destroy

  def friends
    User.where(id: accepted_sent.pluck(:friend_id) + accepted_received.pluck(:user_id))
  end

  def following
    friends
  end
end
 
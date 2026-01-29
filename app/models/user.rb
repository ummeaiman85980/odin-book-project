class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [:google_oauth2, :github]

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

  def sent_pending_requests
    sent_requests.pending
  end

  def received_pending_requests
    received_requests.pending
  end

  def accepted_sent
    sent_requests.accepted
  end

  def accepted_received
    received_requests.accepted
  end

def pending_friend_ids
  sent_pending_requests.pluck(:friend_id)
end

  def can_send_request_to?(other_user)
    return false if self == other_user
    return false if friends.include?(other_user)
    return false if pending_friend_ids.include?(other_user.id)
    true
  end

  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_create do |user|
      user.email = auth.info.email
      user.name = auth.info.name
      user.password = Devise.friendly_token[0, 20]
    end
  end
end
 
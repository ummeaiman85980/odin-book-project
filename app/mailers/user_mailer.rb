class UserMailer < ApplicationMailer
  default from: 'welcome@odinbook.com'

  def welcome_email(user)
    @user = user
    @url = 'http://localhost:3000' # Change this to your production URL

    mail(
      to: @user.email,
      subject: 'Welcome to OdinBook!'
    )
  end
end

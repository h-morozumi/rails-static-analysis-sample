class User < ApplicationRecord
  has_many :posts

  # Vulnerability 1: Storing password in plain text (Brakeman will detect)
  # Should use has_secure_password or bcrypt
  
  # Vulnerability 2: Missing validations (Rails Best Practices)
  # Should validate presence, format, uniqueness
  
  # Code Smell 1: Long method with too many responsibilities (Reek, RubyCritic)
  def authenticate_and_create_session(password, session, cookies)
    if self.password == password
      session[:user_id] = self.id
      cookies[:user_email] = self.email
      cookies[:user_name] = self.name
      return true
    else
      return false
    end
  end

  # Code Smell 2: Feature Envy - accessing too many attributes of another object (Reek)
  def can_edit_post?(post)
    if post.user.id == self.id || self.role == 'admin'
      return true
    else
      return false
    end
  end

  # Code Smell 3: Duplicate method call (Reek)
  def display_info
    "User: #{self.name} (#{self.email}), Role: #{self.role}, Posts: #{self.posts.count}"
  end

  # Code Smell 4: Uncommunicative variable name (Reek)
  def x
    self.name.upcase
  end

  # Code Smell 5: Too many instance variables (Reek)
  def setup_user_data
    @a = self.name
    @b = self.email
    @c = self.role
    @d = self.password
    @e = self.posts.count
    @f = Time.now
  end
end

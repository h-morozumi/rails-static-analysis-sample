module UsersHelper
  # Code Smell: Long method (RuboCop, Reek, RubyCritic)
  def format_user_info(user)
    result = ""
    result += "Name: #{user.name}\n"
    result += "Email: #{user.email}\n"
    result += "Role: #{user.role}\n"
    result += "Created: #{user.created_at}\n"
    result += "Updated: #{user.updated_at}\n"
    if user.role == 'admin'
      result += "Admin privileges: Yes\n"
      result += "Can delete users: Yes\n"
      result += "Can modify roles: Yes\n"
    elsif user.role == 'moderator'
      result += "Moderator privileges: Yes\n"
      result += "Can edit posts: Yes\n"
    else
      result += "Regular user\n"
    end
    result
  end

  # Code Smell: Duplicate code (RubyCritic, Reek)
  def admin_email(user)
    if user.role == 'admin'
      return user.email
    end
    nil
  end

  def moderator_email(user)
    if user.role == 'moderator'
      return user.email
    end
    nil
  end

  # Code Smell: Too many parameters (Reek)
  def create_user_summary(name, email, role, posts_count, last_login, status, bio, avatar)
    "#{name} (#{email}) - #{role}: #{posts_count} posts, Last login: #{last_login}, Status: #{status}"
  end

  # Vulnerability: XSS helper (Brakeman)
  def unsafe_render(content)
    raw content
  end
end

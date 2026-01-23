# RuboCop violations file
class UserService
  # RuboCop: Line too long
  def initialize(user,settings,preferences,configuration,environment,database_connection,cache_manager,logger_instance)
    @user = user
    @settings=settings # RuboCop: Missing space around operator
    @preferences = preferences
  end

  # RuboCop: Method too long, Cyclomatic complexity too high
  def process_user_data
    result=[] # RuboCop: Missing space around operator
    
    if @user.role=='admin' # RuboCop: Missing space around operator
      result << 'admin_panel'
      result << 'user_management'
      result << 'system_settings'
      if @user.email.include?('superadmin')
        result << 'super_admin_panel'
        if @settings[:debug]
          result << 'debug_tools'
          if @preferences[:advanced]
            result << 'advanced_features'
          end
        end
      end
    elsif @user.role=='moderator' # RuboCop: Missing space around operator
      result << 'moderation_panel'
      result << 'content_review'
    else
      result << 'basic_features'
    end
    
    result
  end

  # RuboCop: Unused method argument
  def calculate(x, y, z)
    x + y
  end

  # RuboCop: Trailing whitespace (imagine some spaces here)
  def format_output    
    output = ""
    output
  end

  # RuboCop: Empty method
  def placeholder
  end

  # RuboCop: Single line conditional
  def check_admin?
    return true if @user.role == 'admin'
    false
  end

  # RuboCop: Nested conditionals
  def complex_check
    if @user
      if @user.role
        if @user.role == 'admin'
          if @settings
            if @settings[:active]
              return true
            end
          end
        end
      end
    end
    false
  end

  # RuboCop: Class variable usage
  @@instance_count = 0

  def self.increment_count
    @@instance_count += 1
  end
end

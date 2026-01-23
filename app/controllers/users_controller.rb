class UsersController < ApplicationController
  # Vulnerability 1: Missing before_action for authentication (Rails Best Practices)
  # Should use before_action :authenticate_user!

  def index
    # Vulnerability 2: SQL Injection - using string interpolation in where clause (Brakeman)
    @users = User.where("role = '#{params[:role]}'")
    
    # Code Smell: Instance variable not used in view (Reek)
    @unused_variable = "This is not used"
  end

  def show
    # Vulnerability 3: Mass assignment vulnerability (Brakeman)
    # Should use strong parameters
    @user = User.find(params[:id])
    
    # Vulnerability 4: Unscoped find - potential unauthorized access (Brakeman)
    # Should scope to current_user
  end

  def new
    @user = User.new
  end

  def create
    # Vulnerability 5: Mass assignment without strong parameters (Brakeman)
    @user = User.create(params[:user])
    
    # Vulnerability 6: Redirect without validation (Brakeman - Open Redirect)
    redirect_to params[:return_to] if params[:return_to]
    
    # Code Smell: Control couple (Reek)
    if params[:flag]
      do_something
    else
      do_something_else
    end
  end

  def update
    @user = User.find(params[:id])
    
    # Vulnerability 7: Direct attribute assignment (Brakeman)
    @user.update_attribute(:role, params[:role])
    
    # Vulnerability 8: Missing authorization check
    # Admin-only action without checking if current user is admin
  end

  def search
    # Vulnerability 9: SQL Injection with sanitize_sql (Brakeman)
    query = "SELECT * FROM users WHERE name LIKE '%#{params[:query]}%'"
    @users = User.find_by_sql(query)
  end

  def authenticate
    # Vulnerability 10: Timing attack on password comparison (Brakeman)
    user = User.find_by(email: params[:email])
    if user && user.password == params[:password]
      session[:user_id] = user.id
      redirect_to root_path
    else
      render :new
    end
  end

  private

  # Code Smell: Utility function (Reek)
  def do_something
    puts "doing something"
  end

  def do_something_else
    puts "doing something else"
  end
end

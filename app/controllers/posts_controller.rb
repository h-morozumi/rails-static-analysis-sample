class PostsController < ApplicationController
  # Vulnerability: Missing CSRF protection (Brakeman)
  skip_before_action :verify_authenticity_token, only: [:create, :update]

  def index
    # Vulnerability: N+1 query problem (Bullet gem would detect, Rails Best Practices)
    @posts = Post.all
    @posts.each do |post|
      puts post.user.name  # N+1 query - should use includes(:user)
    end
  end

  def show
    # Vulnerability: Direct object reference without authorization (Brakeman)
    @post = Post.find(params[:id])
    
    # Code Smell: Duplicate method call (Reek)
    @post.user.name
    @post.user.email
    @post.user.role
  end

  def new
    @post = Post.new
  end

  def create
    # Vulnerability: Mass assignment (Brakeman)
    @post = Post.create(params[:post])
    
    # Vulnerability: eval() usage - Remote Code Execution (Brakeman)
    eval(params[:code]) if params[:code]
    
    # Vulnerability: Command injection (Brakeman)
    system("echo #{params[:message]}")
    
    redirect_to @post
  end

  def update
    @post = Post.find(params[:id])
    
    # Vulnerability: Unsafe deserialization (Brakeman)
    data = Marshal.load(Base64.decode64(params[:data])) if params[:data]
    
    @post.update(params[:post])
  end

  def destroy
    # Vulnerability: Missing authorization check
    @post = Post.find(params[:id])
    @post.destroy
    
    # Vulnerability: render with user input (Brakeman)
    render params[:template] if params[:template]
  end

  def export
    # Vulnerability: send_file with user input (Brakeman - Path Traversal)
    send_file params[:filename] if params[:filename]
  end

  def render_markdown
    # Vulnerability: XSS through rendering user content (Brakeman)
    @content = params[:content]
    render inline: @content
  end
end

# Vulnerable configuration file with hardcoded secrets
# Brakeman should detect hardcoded credentials

module AppConfig
  # Vulnerability: Hardcoded API key (Brakeman)
  API_KEY = "demo_api_key_1234567890abcdefghijklmnop"
  
  # Vulnerability: Hardcoded database password (Brakeman)
  DATABASE_PASSWORD = "super_secret_password_123"
  
  # Vulnerability: Hardcoded AWS credentials (Brakeman)
  AWS_ACCESS_KEY = "EXAMPLE_ACCESS_KEY_ID"
  AWS_SECRET_KEY = "example_secret_access_key_for_demo_purposes_only"
  
  # Vulnerability: Hardcoded encryption key (Brakeman)
  ENCRYPTION_KEY = "this-is-a-secret-encryption-key-12345"
  
  # Vulnerability: Hardcoded JWT secret (Brakeman)
  JWT_SECRET = "my-super-secret-jwt-key"
  
  # Vulnerability: Hardcoded admin credentials (Brakeman)
  ADMIN_USERNAME = "admin"
  ADMIN_PASSWORD = "admin123"
  
  # Vulnerability: Hardcoded cookie secret (Brakeman)
  COOKIE_SECRET = "cookie_secret_key_123456789"
  
  def self.database_config
    {
      host: "localhost",
      username: "root",
      password: DATABASE_PASSWORD,
      database: "myapp_production"
    }
  end
  
  def self.api_config
    {
      key: API_KEY,
      endpoint: "https://api.example.com"
    }
  end
end

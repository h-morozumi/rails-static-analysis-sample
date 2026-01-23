class Post < ApplicationRecord
  belongs_to :user

  # Vulnerability: No validation (Rails Best Practices)
  # Should validate presence of title and content

  # Code Smell: Long parameter list (Reek)
  def initialize_post(title, content, user_id, published, featured, priority, category)
    self.title = title
    self.content = content
    self.user_id = user_id
  end

  # Code Smell: Nested iterators (Reek)
  def complex_processing
    results = []
    [1, 2, 3].each do |i|
      [4, 5, 6].each do |j|
        [7, 8, 9].each do |k|
          results << i * j * k
        end
      end
    end
    results
  end
end

class Link < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true, format: URI::regexp(%w[http https])
  validates :short_code, presence: true, uniqueness: true

  before_validation :generate_short_code, on: :create

  private 

  def generate_short_code
    return if short_code.present?

    loop do 
      self.short_code = SecureRandom.alphanumeric(6)
      break unless Link.exists?(short_code: short_code)
    end
  end
end

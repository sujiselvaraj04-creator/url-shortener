class ShortUrl < ApplicationRecord
  belongs_to :user

  before_validation :generate_short_code, on: :create

  validates :original_url, presence: true,
            format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]),
                    message: "must be a valid HTTP or HTTPS URL" }
  validates :short_code, presence: true, uniqueness: true

  def full_short_url(base_url)
    "#{base_url}/s/#{short_code}"
  end

  private

  def generate_short_code
    return if short_code.present?

    loop do
      self.short_code = SecureRandom.alphanumeric(6)
      break unless ShortUrl.exists?(short_code: short_code)
    end
  end
end

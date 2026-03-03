class AddExpiresAtToShortUrls < ActiveRecord::Migration[6.1]
  def change
    add_column :short_urls, :expires_at, :datetime
  end
end

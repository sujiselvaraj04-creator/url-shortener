class CreateShortUrls < ActiveRecord::Migration[6.1]
  def change
    create_table :short_urls do |t|
      t.string :original_url
      t.string :short_code, null: false
      t.integer :clicks_count,default: 0, null: false
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :short_urls, :short_code, unique: true
  end
end

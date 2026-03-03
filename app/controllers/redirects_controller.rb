class RedirectsController < ApplicationController
  def show
    short_url = ShortUrl.find_by(short_code: params[:short_code])

    if short_url.nil?
      render plain: "Short URL not found", status: :not_found

    elsif short_url.expires_at.present? && short_url.expires_at < Time.current
      render plain: "This link has expired", status: :gone

    else
      short_url.increment!(:clicks_count)
      redirect_to short_url.original_url, allow_other_host: true
    end
  end
end

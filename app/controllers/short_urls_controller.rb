class ShortUrlsController < ApplicationController
  before_action :authenticate_user!
  def index
    @short_urls = current_user.short_urls.order(created_at: :desc)

    @total_links = current_user.short_urls.count
    @total_clicks = current_user.short_urls.sum(:clicks_count)

    @most_clicked = current_user.short_urls
                                .order(clicks_count: :desc)
                                .first

    @recent_links = current_user.short_urls
                               .order(created_at: :desc)
                               .limit(5)
  end
  def new
    @short_url = current_user.short_urls.new
  end

  def create
    @short_url = current_user.short_urls.new(short_url_params)
    if @short_url.save
      redirect_to root_path, notice: "Short URL created successfully!"
    else
      render :new
    end
  end
  private

  def short_url_params
    params.require(:short_url).permit(:original_url, :expires_at)
  end
end

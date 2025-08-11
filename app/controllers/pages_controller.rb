class PagesController < ApplicationController
  def home
  end

  def about
  end

  def contact
    @members = ["claire", "toni", "michelle", "daniel"]

    @search_term = params[:member]
    if @search_term
      # the first time you load, there's no search
      # so we should just see everyone
      @members = @members.select do |member|
        member.include?(@search_term)
      end
    end
  end
end

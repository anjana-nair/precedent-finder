class SearchesController < ApplicationController
  def index
    if params[:query].present?
      @results = LegalDocument.search(params[:query]).records
    else
      @results = []
    end
  end

  def autocomplete
    query = params[:q]
    sections = LegalDocument.where("LOWER(section) LIKE LOWER(?)", "%#{query}%").pluck(:section).uniq
    titles = LegalDocument.where("LOWER(title) LIKE LOWER(?)", "%#{query}%").pluck(:title).uniq.take(5) # limit
    suggestions = (sections + titles).uniq
    render json: suggestions
  end
end

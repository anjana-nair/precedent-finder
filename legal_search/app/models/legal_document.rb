class LegalDocument < ApplicationRecord
  include Elasticsearch::Model
  include Elasticsearch::Model::Callbacks

  settings index: { number_of_shards: 1 } do
    mappings dynamic: 'false' do
      indexes :title, analyzer: 'standard'
      indexes :content, analyzer: 'standard'
      indexes :section, analyzer: 'standard'
      indexes :category, analyzer: 'standard'
    end
  end

  def as_indexed_json(options={})
    self.as_json(only: [:title, :content, :section, :category])
  end
end

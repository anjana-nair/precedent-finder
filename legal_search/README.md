# Precedent Search

A Ruby on Rails application that searches through Indian legal documents, statutes, and case laws to find precedents for a given section or article, optimized with Elasticsearch.

## Features

- Search Indian legal statutes and case laws
- Find precedents by section or keyword
- Powered by Elasticsearch for fast search

## Setup Instructions

### Prerequisites

- Ruby 3.1+
- Rails 7.2+
- Elasticsearch 8.x
- SQLite (default)

### Installation

1. Clone or navigate to the project directory.

2. Install dependencies:
   ```
   bundle install
   ```

3. Set up the database:
   ```
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. Install and start Elasticsearch:
   - Download and extract Elasticsearch.
   - Disable security in config/elasticsearch.yml: `xpack.security.enabled: false`
   - Start Elasticsearch as a non-root user.

5. Create Elasticsearch index:
   ```
   rails runner "LegalDocument.__elasticsearch__.create_index! force: true"
   ```

6. Import data to Elasticsearch:
   ```
   rails runner "LegalDocument.import"
   ```

7. Start the Rails server:
   ```
   rails server
   ```

8. Access the app at http://localhost:3000

## Usage

- Enter a section number (e.g., 302) or keyword in the search box.
- View results including statutes and related case laws.

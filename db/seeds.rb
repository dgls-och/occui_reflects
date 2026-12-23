articles = [
  {
    title: "Getting Started with Ruby on Rails",
    description: "A beginner-friendly guide to building web applications using Ruby on Rails."
  },
  {
    title: "Understanding MVC Architecture",
    description: "Learn how the Model-View-Controller pattern helps organize Rails applications."
  },
  {
    title: "Mastering Active Record",
    description: "Explore Active Record associations, validations, callbacks, and database queries."
  },
  {
    title: "RESTful APIs with Rails",
    description: "A practical introduction to building RESTful APIs using Ruby on Rails."
  },
  {
    title: "Rails Authentication",
    description: "Learn how to implement secure user authentication and authorization in Rails."
  },
  {
    title: "Working with PostgreSQL",
    description: "Discover how to integrate PostgreSQL with your Rails application."
  },
  {
    title: "Background Jobs in Rails",
    description: "Understand how to process asynchronous tasks using Active Job and Sidekiq."
  },
  {
    title: "Testing Rails Applications",
    description: "Explore automated testing with RSpec, fixtures, factories, and integration tests."
  },
  {
    title: "Building Modern UIs with Hotwire",
    description: "Learn how Turbo and Stimulus make it possible to build interactive interfaces with minimal JavaScript."
  },
  {
    title: "Deploying Rails Applications",
    description: "A step-by-step overview of deploying Rails applications to production."
  }
]

articles.each do |article|
  Article.find_or_create_by!(title: article[:title]) do |record|
    record.description = article[:description]
  end
end

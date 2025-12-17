require "test_helper"

class UserViewsBooksTest < ActionDispatch::IntegrationTest
  test "user can view books index and book show page" do
    book = Book.create!(name: "Sample Book")

    # Visit books index
    get books_path
    assert_response :success
    assert_match "Sample Book", @response.body

    # Visit book show page
    get book_path(book)
    assert_response :success
    assert_match "Sample Book", @response.body
  end
end

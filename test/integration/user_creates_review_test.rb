require "test_helper"

class UserCreatesReviewTest < ActionDispatch::IntegrationTest
  test "logged-in user can create a review for a book" do
    password = "StrongPass123!"

    user = User.create!(
      email: "user@test.com",
      password: password,
      password_confirmation: password,
      date_of_birth: 20.years.ago.to_date
    )

    book = Book.create!(name: "Reviewable Book")

    # 1) Log in via Devise session route
    post user_session_path, params: {
      user: {
        email: user.email,
        password: password
      }
    }

    follow_redirect!
    assert_response :success

    # 2) Create review through the real controller endpoint
    assert_difference("Review.count", 1) do
      post book_reviews_path(book), params: {
        review: {
          title: "Nice Book",
          description: "Really enjoyed it",
          score: 5
        }
      }
    end

    # 3) Should redirect back to book page
    assert_redirected_to book_path(book)
  end
end

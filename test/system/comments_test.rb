require "application_system_test_case"

class CommentsTest < ApplicationSystemTestCase
  include ActiveJob::TestHelper
  
  setup do
    @publication = publications(:one)
    @original_adapter = ActiveJob::Base.queue_adapter
    ActiveJob::Base.queue_adapter = :inline
  end

  teardown do
    ActiveJob::Base.queue_adapter = @original_adapter
  end

  test "real-time chat and delete button visibility" do
    # Start Session A
    using_session("Session A") do
      visit publication_url(@publication)
      assert_selector "h1", text: @publication.title
      assert_selector "#comments"
      sleep 0.5 # Allow websocket to connect
    end

    # Start Session B
    using_session("Session B") do
      visit publication_url(@publication)
      assert_selector "#comments"
      sleep 0.5 # Allow websocket to connect
      
      fill_in "comment[content]", with: "Hello from Session B!"
      click_on "Enviar"

      # Session B should see the comment and the delete button
      assert_text "Hello from Session B!", wait: 5
      
      # The delete button text is "Apagar"
      assert_selector "button", text: "Apagar", visible: true
    end

    # Switch back to Session A to verify WebSocket update
    using_session("Session A") do
      # Message should appear without refresh
      assert_text "Hello from Session B!", wait: 5
      
      # Session A should NOT see the delete button for Session B's comment
      assert_no_selector "button", text: "Apagar", visible: true
    end
  end
end

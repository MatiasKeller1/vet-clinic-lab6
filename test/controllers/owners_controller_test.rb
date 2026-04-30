require "test_helper"

class OwnersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @owner = owners(:camila)
  end

  test "should get index" do
    get owners_url
    assert_response :success
  end

  test "should show owner" do
    get owner_url(@owner)
    assert_response :success
  end

  test "should get new" do
    get new_owner_url
    assert_response :success
  end

  test "should get edit" do
    get edit_owner_url(@owner)
    assert_response :success
  end

  test "should create owner with valid params" do
    assert_difference "Owner.count", 1 do
      post owners_url, params: { owner: {
        first_name: "Newt",
        last_name:  "Owner",
        email:      "new.owner@example.com",
        phone:      "+56 9 9999 9999",
        address:    "New address"
      } }
    end

    assert_redirected_to owner_url(Owner.last)
    follow_redirect!
    assert_match(/successfully created/i, flash[:notice].to_s)
  end

  test "should not create owner with invalid params and re-render new" do
    assert_no_difference "Owner.count" do
      post owners_url, params: { owner: {
        first_name: "",
        last_name:  "Nope",
        email:      "invalid-email",
        phone:      "",
        address:    ""
      } }
    end

    assert_response :unprocessable_entity
  end

  test "should update owner with valid params" do
    patch owner_url(@owner), params: { owner: { phone: "+56 9 0000 0000" } }
    assert_redirected_to owner_url(@owner)
    assert_match(/successfully updated/i, flash[:notice].to_s)
    assert_equal "+56 9 0000 0000", @owner.reload.phone
  end

  test "should not update owner with invalid params" do
    patch owner_url(@owner), params: { owner: { email: "" } }
    assert_response :unprocessable_entity
  end

  test "should destroy owner" do
    assert_difference "Owner.count", -1 do
      delete owner_url(@owner)
    end

    assert_redirected_to owners_url
    assert_match(/successfully deleted/i, flash[:notice].to_s)
  end
end

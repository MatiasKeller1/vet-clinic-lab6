require "test_helper"

class PetsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @pet   = pets(:toby)
    @owner = owners(:camila)
  end

  test "should get index" do
    get pets_url
    assert_response :success
  end

  test "should show pet" do
    get pet_url(@pet)
    assert_response :success
  end

  test "should get new" do
    get new_pet_url
    assert_response :success
  end

  test "should get edit" do
    get edit_pet_url(@pet)
    assert_response :success
  end

  test "should create pet with valid params" do
    assert_difference "Pet.count", 1 do
      post pets_url, params: { pet: {
        name:          "rex",
        species:       "dog",
        breed:         "Mixed",
        date_of_birth: 2.years.ago.to_date,
        weight:        12.5,
        owner_id:      @owner.id
      } }
    end

    assert_redirected_to pet_url(Pet.last)
    assert_match(/successfully created/i, flash[:notice].to_s)
  end

  test "should not create pet with invalid params" do
    assert_no_difference "Pet.count" do
      post pets_url, params: { pet: {
        name:          "",
        species:       "dragon",
        breed:         "",
        date_of_birth: 1.year.from_now.to_date,
        weight:        -1,
        owner_id:      nil
      } }
    end

    assert_response :unprocessable_entity
  end

  test "should update pet with valid params" do
    patch pet_url(@pet), params: { pet: { weight: 30.0 } }
    assert_redirected_to pet_url(@pet)
    assert_in_delta 30.0, @pet.reload.weight, 0.001
  end

  test "should not update pet with invalid params" do
    patch pet_url(@pet), params: { pet: { species: "dragon" } }
    assert_response :unprocessable_entity
  end

  test "should destroy pet" do
    assert_difference "Pet.count", -1 do
      delete pet_url(@pet)
    end

    assert_redirected_to pets_url
  end
end

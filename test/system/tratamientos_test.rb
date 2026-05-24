require "application_system_test_case"

class TratamientosTest < ApplicationSystemTestCase
  setup do
    @tratamiento = tratamientos(:one)
  end

  test "visiting the index" do
    visit tratamientos_url
    assert_selector "h1", text: "Tratamientos"
  end

  test "should create tratamiento" do
    visit tratamientos_url
    click_on "New tratamiento"

    fill_in "Cita", with: @tratamiento.cita_id
    fill_in "Proveedor", with: @tratamiento.proveedor_id
    click_on "Create Tratamiento"

    assert_text "Tratamiento was successfully created"
    click_on "Back"
  end

  test "should update Tratamiento" do
    visit tratamiento_url(@tratamiento)
    click_on "Edit this tratamiento", match: :first

    fill_in "Cita", with: @tratamiento.cita_id
    fill_in "Proveedor", with: @tratamiento.proveedor_id
    click_on "Update Tratamiento"

    assert_text "Tratamiento was successfully updated"
    click_on "Back"
  end

  test "should destroy Tratamiento" do
    visit tratamiento_url(@tratamiento)
    click_on "Destroy this tratamiento", match: :first

    assert_text "Tratamiento was successfully destroyed"
  end
end

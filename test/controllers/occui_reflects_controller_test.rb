require "test_helper"

class OccuiReflectsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @occui_reflect = occui_reflects(:one)
  end

  test "should get index" do
    get occui_reflects_url
    assert_response :success
  end

  test "should get new" do
    get new_occui_reflect_url
    assert_response :success
  end

  test "should create occui_reflect" do
    assert_difference("OccuiReflect.count") do
      post occui_reflects_url, params: { occui_reflect: { description: @occui_reflect.description, title: @occui_reflect.title } }
    end

    assert_redirected_to occui_reflect_url(OccuiReflect.last)
  end

  test "should show occui_reflect" do
    get occui_reflect_url(@occui_reflect)
    assert_response :success
  end

  test "should get edit" do
    get edit_occui_reflect_url(@occui_reflect)
    assert_response :success
  end

  test "should update occui_reflect" do
    patch occui_reflect_url(@occui_reflect), params: { occui_reflect: { description: @occui_reflect.description, title: @occui_reflect.title } }
    assert_redirected_to occui_reflect_url(@occui_reflect)
  end

  test "should destroy occui_reflect" do
    assert_difference("OccuiReflect.count", -1) do
      delete occui_reflect_url(@occui_reflect)
    end

    assert_redirected_to occui_reflects_url
  end
end

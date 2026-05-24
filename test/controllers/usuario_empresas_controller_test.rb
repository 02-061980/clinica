require "test_helper"

class UsuarioEmpresasControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get usuario_empresas_new_url
    assert_response :success
  end

  test "should get create" do
    get usuario_empresas_create_url
    assert_response :success
  end
end

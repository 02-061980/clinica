json.extract! medico, :id, :nombre, :direccion, :telefono, :correo, :created_at, :updated_at
json.url medico_url(medico, format: :json)

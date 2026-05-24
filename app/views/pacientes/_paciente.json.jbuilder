json.extract! paciente, :id, :nombre, :direccion, :telefono, :correo, :nit, :cui, :created_at, :updated_at
json.url paciente_url(paciente, format: :json)

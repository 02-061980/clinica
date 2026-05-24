json.extract! proveedor, :id, :tipo, :nombre, :direccion, :telefono, :correo, :created_at, :updated_at
json.url proveedor_url(proveedor, format: :json)

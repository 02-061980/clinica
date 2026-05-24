json.extract! cita, :id, :paciente_id, :medico_id, :fecha, :diagnostico, :cita_id, :created_at, :updated_at
json.url cita_url(cita, format: :json)

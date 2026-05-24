# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2026_05_09_223034) do
  create_table "citas", force: :cascade do |t|
    t.integer "paciente_id"
    t.integer "medico_id"
    t.datetime "fecha"
    t.text "diagnostico"
    t.integer "cita_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "empresas", force: :cascade do |t|
    t.string "nombre"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "clientede"
    t.string "nit"
  end

  create_table "facturas", force: :cascade do |t|
    t.decimal "total"
    t.string "estado"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "descripcion"
    t.string "numero"
    t.date "fechaEmis"
    t.integer "empresa_id", null: false
    t.integer "origen"
    t.index ["empresa_id"], name: "index_facturas_on_empresa_id"
  end

# Could not dump table "facturascopia" because of following StandardError
#   Unknown type 'NUM' for column 'total'


  create_table "medicos", force: :cascade do |t|
    t.string "nombre"
    t.string "direccion"
    t.string "telefono"
    t.string "correo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "pacientes", force: :cascade do |t|
    t.string "nombre"
    t.string "direccion"
    t.string "telefono"
    t.string "correo"
    t.string "nit"
    t.string "cui"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "pagos", force: :cascade do |t|
    t.integer "factura_id", null: false
    t.decimal "monto"
    t.date "fecha"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "numero"
    t.index ["factura_id"], name: "index_pagos_on_factura_id"
  end

  create_table "proveedores", force: :cascade do |t|
    t.integer "tipo"
    t.string "nombre"
    t.string "direccion"
    t.string "telefono"
    t.string "correo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tratamientos", force: :cascade do |t|
    t.integer "cita_id"
    t.integer "proveedor_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "usuario_empresas", force: :cascade do |t|
    t.integer "usuario_id", null: false
    t.integer "empresa_id", null: false
    t.string "rol"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["empresa_id"], name: "index_usuario_empresas_on_empresa_id"
    t.index ["usuario_id"], name: "index_usuario_empresas_on_usuario_id"
  end

# Could not dump table "usuarios" because of following StandardError
#   Unknown type '' for column 'permisos'


  add_foreign_key "facturas", "empresas"
  add_foreign_key "pagos", "facturas"
  add_foreign_key "usuario_empresas", "empresas"
  add_foreign_key "usuario_empresas", "usuarios"
end

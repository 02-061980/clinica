# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#
#
   Usuario.delete_all

   Usuario.create!(
  nombre: "Orquideas",
  email: "orquideas@gmail.com",
  password: "orquideas",                     # Rails encripta esto
  empresa_id: 1,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "Margaritas",
  email: "margaritas@gmail.com",
  password: "margaritas",                     # Rails encripta esto
  empresa_id: 2,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "Girasoles",
  email: "girasoles@gmail.com",
  password: "girasoles",                     # Rails encripta esto
  empresa_id: 3,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "Magnolias",
  email: "magnolias@gmail.com",
  password: "magnolias",                     # Rails encripta esto
  empresa_id: 4,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "PDI",
  email: "pdi@gmail.com",
  password: "pdi",                     # Rails encripta esto
  empresa_id: 5,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "TDI",
  email: "tdi@gmail.com",
  password: "tdi",                     # Rails encripta esto
  empresa_id: 6,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "Monterrey",
  email: "monterrey@gmail.com",
  password: "monterrey",                     # Rails encripta esto
  empresa_id: 7,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "Raul",
  email: "raul@gmail.com",
  password: "raul",                     # Rails encripta esto
  empresa_id: 99,
  permisos: "empresas,index 
empresas,show 
empresas,new 
empresas,create 
empresas,edit 
empresas,update 
empresas,destroy 
facturas,index 
facturas,show 
facturas,new  
facturas,create 
facturas,edit  
facturas,update 
facturas,destroy 
facturas,pendientes
pagos,index 
pagos,show 
pagos,new 
pagos,create 
pagos,edit 
pagos,update 
pagos,destroy 
usuarios,index 
usuarios,show 
usuarios,new  
usuarios,create 
usuarios,edit 
usuarios,update 
usuarios,destroy 
sessions,new 
sessions,create"
)
   Usuario.create!(
  nombre: "Consulta",
  email: "consulta@gmail.com",
  password: "consulta",                     # Rails encripta esto
  empresa_id: 88,
  permisos: "empresas,index 
empresas,show 
facturas,index 
facturas,show 
facturas,pendientes
pagos,index 
pagos,show 
usuarios,index 
usuarios,show 
sessions,new 
sessions,create"
)


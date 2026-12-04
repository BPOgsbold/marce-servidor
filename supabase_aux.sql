-- Control de AUX (auxiliares del marcador) por día: el archivo que se sube cada hora reemplaza el del día.
-- filas = [[cedula, asesor, campana, grupo, hora "HH:00", { "READY": segundos, "VENTA": segundos, ... }], ...]
create table if not exists marce_aux_dia (
  dia date primary key,
  filas jsonb not null default '[]'::jsonb,
  archivo text,
  cargado_por text,
  actualizado timestamptz default now()
);
alter table marce_aux_dia enable row level security;

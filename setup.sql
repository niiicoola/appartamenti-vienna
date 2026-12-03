-- Esegui questo script una volta in Supabase: SQL Editor → New query → Run.

create table if not exists public.apartments (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- Accesso con la chiave pubblica: chiunque abbia il link può leggere e modificare.
alter table public.apartments enable row level security;
grant select, insert, update, delete on public.apartments to anon;

drop policy if exists "lettura pubblica" on public.apartments;
drop policy if exists "inserimento pubblico" on public.apartments;
drop policy if exists "modifica pubblica" on public.apartments;
drop policy if exists "eliminazione pubblica" on public.apartments;

create policy "lettura pubblica" on public.apartments for select to anon using (true);
create policy "inserimento pubblico" on public.apartments for insert to anon with check (true);
create policy "modifica pubblica" on public.apartments for update to anon using (true) with check (true);
create policy "eliminazione pubblica" on public.apartments for delete to anon using (true);

-- Aggiornamenti in tempo reale tra chi ha la pagina aperta.
do $$
begin
  alter publication supabase_realtime add table public.apartments;
exception when duplicate_object then null;
end $$;

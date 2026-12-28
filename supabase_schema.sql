-- Schéma SQL Supabase pour la synchronisation multi-appareils de WapShop
create table if not exists public.wapshop_states (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  shop_slug text not null unique,
  state_json jsonb not null,
  updated_at timestamptz not null default now()
);

-- Sécurité Row Level Security (RLS)
alter table public.wapshop_states enable row level security;

create policy "Lecture de sa propre boutique"
  on public.wapshop_states for select
  using (auth.uid() = user_id);

create policy "Insertion de sa propre boutique"
  on public.wapshop_states for insert
  with check (auth.uid() = user_id);

create policy "Mise à jour de sa propre boutique"
  on public.wapshop_states for update
  using (auth.uid() = user_id);

create table public.portfolio_content (id text primary key, data jsonb not null default '{}', updated_at timestamptz default now());
create table public.messages (id bigint generated always as identity primary key, name text, email text, subject text, message text, is_read boolean not null default false, created_at timestamptz not null default now());
create table public.admins (user_id uuid primary key references auth.users on delete cascade);

create function public.is_admin() returns boolean language sql security definer set search_path = '' stable
as $$ select exists (select 1 from public.admins where user_id = auth.uid()) $$;

alter table public.portfolio_content enable row level security;
alter table public.messages enable row level security;
alter table public.admins enable row level security;

create policy "public read" on public.portfolio_content for select using (true);
create policy "admin update" on public.portfolio_content for update using (public.is_admin()) with check (public.is_admin());
create policy "anyone can send" on public.messages for insert with check (is_read = false);
create policy "admin read" on public.messages for select using (public.is_admin());
create policy "admin mark" on public.messages for update using (public.is_admin());
create policy "admin delete" on public.messages for delete using (public.is_admin());

insert into public.portfolio_content (id) values ('main');

insert into storage.buckets (id, name, public) values ('portfolio', 'portfolio', true);
create policy "admin upload" on storage.objects for insert with check (bucket_id = 'portfolio' and public.is_admin());

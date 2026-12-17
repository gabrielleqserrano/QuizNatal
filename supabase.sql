-- Quiz de Natal: banco de dados.
-- 1) Troque o e-mail na linha marcada abaixo pelo seu.
-- 2) Cole tudo no SQL Editor do Supabase e clique em Run.

create table if not exists public.donas (email text primary key);
insert into public.donas (email) values ('SEU_EMAIL@exemplo.com')  -- <<< TROQUE AQUI
  on conflict do nothing;

create table if not exists public.config (
  id int primary key default 1 check (id = 1),
  data jsonb not null,
  updated_at timestamptz default now()
);

create table if not exists public.reservas (
  gift_id text primary key,
  token text not null,
  created_at timestamptz default now()
);

alter table public.donas enable row level security;
alter table public.config enable row level security;
alter table public.reservas enable row level security;

create or replace function public.eh_dona() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from donas where lower(email) = lower(coalesce(auth.jwt() ->> 'email', '')));
$$;

-- config: todo mundo lê, só a dona grava
drop policy if exists config_ler on public.config;
drop policy if exists config_inserir on public.config;
drop policy if exists config_atualizar on public.config;
create policy config_ler on public.config for select using (true);
create policy config_inserir on public.config for insert to authenticated with check (public.eh_dona());
create policy config_atualizar on public.config for update to authenticated using (public.eh_dona()) with check (public.eh_dona());

-- reservas: todo mundo vê quais presentes estão reservados (sem o token), só a dona apaga direto
drop policy if exists reservas_ler on public.reservas;
drop policy if exists reservas_apagar on public.reservas;
create policy reservas_ler on public.reservas for select using (true);
create policy reservas_apagar on public.reservas for delete to authenticated using (public.eh_dona());

revoke all on public.reservas from anon, authenticated;
grant select (gift_id, created_at) on public.reservas to anon, authenticated;
grant delete on public.reservas to authenticated;
revoke all on public.donas from anon, authenticated;
grant select on public.config to anon, authenticated;
grant insert, update on public.config to authenticated;

-- reservar e desfazer: só por estas funções, que conferem o token de quem reservou
create or replace function public.reservar(p_gift text, p_tok text) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  if p_gift is null or length(p_gift) > 40 or length(coalesce(p_tok, '')) < 12 then return false; end if;
  insert into reservas (gift_id, token) values (p_gift, p_tok) on conflict (gift_id) do nothing;
  return found;
end $$;

create or replace function public.liberar(p_gift text, p_tok text) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  delete from reservas where gift_id = p_gift and token = p_tok;
  return found;
end $$;

revoke all on function public.reservar(text, text) from public;
revoke all on function public.liberar(text, text) from public;
grant execute on function public.reservar(text, text) to anon, authenticated;
grant execute on function public.liberar(text, text) to anon, authenticated;

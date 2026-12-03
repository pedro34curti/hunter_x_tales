-- Hunter x Tales: cole este arquivo inteiro no SQL Editor do Supabase e clique em Run.
-- ===== TABELAS (espelho do SQLite) =====
create table public.campanhas (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  nome text not null,
  mestre text not null,
  descricao text not null default '',
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.personagens (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  campanha_id uuid references public.campanhas(id) on delete set null,
  nome text not null,
  conceito text not null default '',
  tipo_nen text not null,
  atributo_1 int not null default 0,
  atributo_2 int not null default 0,
  atributo_3 int not null default 0,
  atributo_4 int not null default 0,
  pontos_desenvolvimento int not null default 0,
  foto_url text,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.tecnicas_nen (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  personagem_id uuid not null references public.personagens(id) on delete cascade,
  nome text not null,
  descricao text not null default '',
  grau int not null default 1 check (grau between 1 and 5),
  custo int not null default 0,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.tracos (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  nome text not null,
  descricao text not null default '',
  efeito text not null default '',
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.personagem_tracos (
  personagem_id uuid not null references public.personagens(id) on delete cascade,
  traco_id uuid not null references public.tracos(id) on delete cascade,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  primary key (personagem_id, traco_id)
);

create table public.itens (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  personagem_id uuid not null references public.personagens(id) on delete cascade,
  nome text not null,
  quantidade int not null default 1 check (quantidade >= 0),
  descricao text not null default '',
  foto_url text,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

-- Índices para o pull por updated_at
create index on public.campanhas (user_id, updated_at);
create index on public.personagens (user_id, updated_at);
create index on public.tecnicas_nen (user_id, updated_at);
create index on public.tracos (user_id, updated_at);
create index on public.personagem_tracos (user_id, updated_at);
create index on public.itens (user_id, updated_at);

-- ===== "ÚLTIMA ALTERAÇÃO VENCE" no servidor =====
-- Se chegar um update mais velho que o registro atual, ele é ignorado.
create or replace function public.ultima_alteracao_vence()
returns trigger language plpgsql as $$
begin
  if new.updated_at < old.updated_at then
    return null; -- ignora a atualização antiga
  end if;
  return new;
end;
$$;

create trigger t_campanhas before update on public.campanhas for each row execute function public.ultima_alteracao_vence();
create trigger t_personagens before update on public.personagens for each row execute function public.ultima_alteracao_vence();
create trigger t_tecnicas before update on public.tecnicas_nen for each row execute function public.ultima_alteracao_vence();
create trigger t_tracos before update on public.tracos for each row execute function public.ultima_alteracao_vence();
create trigger t_personagem_tracos before update on public.personagem_tracos for each row execute function public.ultima_alteracao_vence();
create trigger t_itens before update on public.itens for each row execute function public.ultima_alteracao_vence();

-- ===== RLS: cada usuário só acessa os próprios registros =====
alter table public.campanhas enable row level security;
alter table public.personagens enable row level security;
alter table public.tecnicas_nen enable row level security;
alter table public.tracos enable row level security;
alter table public.personagem_tracos enable row level security;
alter table public.itens enable row level security;

create policy "dono" on public.campanhas for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.personagens for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.tecnicas_nen for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.tracos for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.personagem_tracos for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.itens for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- ===== STORAGE: bucket privado "fotos", pasta por usuário =====
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', false)
on conflict (id) do nothing;

-- Caminho do arquivo: <user_id>/<nome-do-arquivo>.jpg
create policy "fotos_select" on storage.objects for select to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos_insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos_update" on storage.objects for update to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos_delete" on storage.objects for delete to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);

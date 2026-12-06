-- نفّذ هذا الجزء مرة واحدة في Supabase > SQL Editor > New query
-- جدول إعدادات المتجر حتى تظهر التغييرات لكل الزبائن
create table if not exists public.store_settings (
  id integer primary key check (id = 1),
  store_name text not null default 'MODA MEN',
  whatsapp text not null default '',
  description text not null default 'ملابس رجالية وأحذية'
);

alter table public.store_settings enable row level security;

drop policy if exists "Public can read store settings" on public.store_settings;
create policy "Public can read store settings"
on public.store_settings for select to anon, authenticated using (true);

drop policy if exists "Authenticated can insert store settings" on public.store_settings;
create policy "Authenticated can insert store settings"
on public.store_settings for insert to authenticated with check (true);

drop policy if exists "Authenticated can update store settings" on public.store_settings;
create policy "Authenticated can update store settings"
on public.store_settings for update to authenticated using (true) with check (true);

insert into public.store_settings (id, store_name, whatsapp, description)
values (1, 'MODA MEN', '', 'ملابس رجالية وأحذية')
on conflict (id) do nothing;

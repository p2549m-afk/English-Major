-- SMART SAVING: รันไฟล์นี้ใน Supabase > SQL Editor ครั้งเดียว
create table if not exists ss_users    (id text primary key, data jsonb not null);
create table if not exists ss_admins   (id text primary key, data jsonb not null);
create table if not exists ss_pay      (id text primary key, data jsonb not null);
create table if not exists ss_notif    (id text primary key, data jsonb not null);
create table if not exists ss_audit    (id text primary key, data jsonb not null);
create table if not exists ss_settings (id text primary key, data jsonb not null);

alter table ss_users    enable row level security;
alter table ss_admins   enable row level security;
alter table ss_pay      enable row level security;
alter table ss_notif    enable row level security;
alter table ss_audit    enable row level security;
alter table ss_settings enable row level security;

-- คำเตือน: นโยบายนี้เปิดให้ทุกคนที่มี anon key อ่าน/เขียนได้ (ใช้ทดสอบเท่านั้น)
create policy "anon_all" on ss_users    for all to anon using (true) with check (true);
create policy "anon_all" on ss_admins   for all to anon using (true) with check (true);
create policy "anon_all" on ss_pay      for all to anon using (true) with check (true);
create policy "anon_all" on ss_notif    for all to anon using (true) with check (true);
create policy "anon_all" on ss_audit    for all to anon using (true) with check (true);
create policy "anon_all" on ss_settings for all to anon using (true) with check (true);

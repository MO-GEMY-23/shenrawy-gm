-- Run this file in Supabase SQL Editor.
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null default 'أعمال خشبية',
  description text default '',
  image_url text not null,
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.services (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text default '',
  sort_order int not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.projects enable row level security;
alter table public.services enable row level security;
create policy "Public can view published projects" on public.projects for select using (is_published = true);
create policy "Admins can manage projects" on public.projects for all to authenticated using (true) with check (true);
create policy "Public can view active services" on public.services for select using (is_active = true);
create policy "Admins can manage services" on public.services for all to authenticated using (true) with check (true);
insert into storage.buckets (id, name, public) values ('project-images','project-images',true) on conflict (id) do nothing;
create policy "Public can view project images" on storage.objects for select using (bucket_id = 'project-images');
create policy "Admins can upload project images" on storage.objects for insert to authenticated with check (bucket_id = 'project-images');
create policy "Admins can delete project images" on storage.objects for delete to authenticated using (bucket_id = 'project-images');
insert into public.services (title, description, sort_order) values
('تصنيع الأبواب','تصنيع أبواب خشبية بتصميمات ومقاسات تناسب احتياجك.',1),
('تصنيع الشبابيك','تفصيل وتنفيذ الشبابيك الخشبية بعناية في المقاسات والتشطيب.',2),
('التفصيل والتركيب','تنفيذ الأعمال حسب الطلب مع إمكانية المعاينة والاتفاق على التفاصيل.',3);

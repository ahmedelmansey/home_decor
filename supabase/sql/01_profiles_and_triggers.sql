-- 1. إنشاء جدول profiles مع ربطه بـ auth.users
create table if not exists public.profiles (
  id uuid references auth.users(id) on delete cascade primary key,
  email text,
  name text,
  mobile_number text,
  date_of_birth text,
  avatar_url text,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

-- 2. تفعيل Row Level Security
alter table public.profiles enable row level security;

-- 3. صلاحيات القراءة والتعديل للمستخدم على بروفايله فقط
drop policy if exists "Users can view own profile" on public.profiles;
create policy "Users can view own profile"
on public.profiles for select
using (auth.uid() = id);

drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile"
on public.profiles for update
using (auth.uid() = id)
with check (auth.uid() = id);

-- 4. دالة نقل بيانات التسجيل الجديد (Email / Google / Facebook) إلى profiles
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, email, name, mobile_number, date_of_birth, avatar_url)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data ->> 'name', new.raw_user_meta_data ->> 'full_name'),
    new.raw_user_meta_data ->> 'mobile_number',
    new.raw_user_meta_data ->> 'date_of_birth',
    coalesce(new.raw_user_meta_data ->> 'avatarUrl', new.raw_user_meta_data ->> 'avatar_url')
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- 5. دالة مزامنة التعديلات من auth.users إلى profiles
create or replace function public.handle_user_updated()
returns trigger
language plpgsql
security definer set search_path = ''
as $$
begin
  update public.profiles
  set
    email = new.email,
    name = coalesce(new.raw_user_meta_data ->> 'name', new.raw_user_meta_data ->> 'full_name', name),
    mobile_number = coalesce(new.raw_user_meta_data ->> 'mobile_number', mobile_number),
    date_of_birth = coalesce(new.raw_user_meta_data ->> 'date_of_birth', date_of_birth),
    avatar_url = coalesce(new.raw_user_meta_data ->> 'avatarUrl', new.raw_user_meta_data ->> 'avatar_url', avatar_url),
    updated_at = now()
  where id = new.id;
  return new;
end;
$$;

drop trigger if exists on_auth_user_updated on auth.users;
create trigger on_auth_user_updated
  after update on auth.users
  for each row execute procedure public.handle_user_updated();
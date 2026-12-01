-- Existing activities are free unless their creator marks them as paid.
begin;

alter table public.posts
  add column if not exists requires_payment boolean not null default false;

-- Nearby functions return public.posts rows, so they include the new column.
notify pgrst, 'reload schema';
commit;

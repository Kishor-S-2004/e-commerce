-- Run this in Supabase SQL Editor if favorites do not persist.
-- RLS blocks UPDATE silently (0 rows updated) unless policies exist.

alter table public.product_categories enable row level security;
alter table public.products enable row level security;

-- SELECT (required for reads and for UPDATE to find rows)
drop policy if exists "Allow public read on product_categories" on public.product_categories;
create policy "Allow public read on product_categories"
  on public.product_categories for select
  to anon, authenticated
  using (true);

drop policy if exists "Allow public read on products" on public.products;
create policy "Allow public read on products"
  on public.products for select
  to anon, authenticated
  using (true);

-- UPDATE (required to save product_isFav)
drop policy if exists "Allow public update products" on public.products;
create policy "Allow public update products"
  on public.products for update
  to anon, authenticated
  using (true)
  with check (true);

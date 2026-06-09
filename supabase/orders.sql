-- Orders + checkout RPC
-- Run in Supabase SQL Editor after products/cart tables exist.

create table if not exists public.orders (
  order_id    uuid primary key default gen_random_uuid(),
  user_id     uuid not null references auth.users (id) on delete cascade,
  total_price integer not null check (total_price >= 0),
  created_at  timestamptz not null default now()
);

create table if not exists public.order_items (
  order_item_id uuid primary key default gen_random_uuid(),
  order_id      uuid not null references public.orders (order_id) on delete cascade,
  product_id    uuid not null references public.products (id),
  quantity      integer not null check (quantity > 0),
  unit_price    integer not null check (unit_price >= 0)
);

alter table public.orders enable row level security;
alter table public.order_items enable row level security;

create policy "Users can read own orders"
  on public.orders for select to authenticated
  using (user_id = auth.uid());

create policy "Users can insert own orders"
  on public.orders for insert to authenticated
  with check (user_id = auth.uid());

create policy "Users can read own order items"
  on public.order_items for select to authenticated
  using (
    exists (
      select 1 from public.orders o
      where o.order_id = order_items.order_id and o.user_id = auth.uid()
    )
  );

create policy "Users can insert own order items"
  on public.order_items for insert to authenticated
  with check (
    exists (
      select 1 from public.orders o
      where o.order_id = order_items.order_id and o.user_id = auth.uid()
    )
  );

create or replace function public.place_order(p_user_id uuid default auth.uid())
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_order_id uuid;
  v_total integer;
begin
  if p_user_id is null or p_user_id is distinct from auth.uid() then
    raise exception 'Not authenticated';
  end if;

  select coalesce(sum(p.price * c.quantity), 0)::integer
  into v_total
  from public.cart c
  inner join public.products p on p.id = c.product_id
  where c.user_id = p_user_id;

  if v_total = 0 then
    raise exception 'Cart is empty';
  end if;

  insert into public.orders (user_id, total_price)
  values (p_user_id, v_total)
  returning order_id into v_order_id;

  insert into public.order_items (order_id, product_id, quantity, unit_price)
  select v_order_id, c.product_id, c.quantity, p.price::integer
  from public.cart c
  inner join public.products p on p.id = c.product_id
  where c.user_id = p_user_id;

  delete from public.cart where user_id = p_user_id;

  return v_order_id;
end;
$$;

grant execute on function public.place_order(uuid) to authenticated;

-- Le beige revient à la place du multicolore. La fiche multicolore est conservée (inactive) pour les commandes déjà enregistrées.
begin;

update public.products set active = true, sort_order = m.sort_order
from (select sort_order from public.products where slug = 'zman-multicolore' and collection = 'zman') m
where slug = 'zman-beige' and collection = 'zman';

insert into public.promo_code_products (code, product_slug)
select code, 'zman-beige' from public.promo_code_products where product_slug = 'zman-multicolore'
on conflict do nothing;

update public.products set active = false
where slug = 'zman-multicolore' and collection = 'zman'
and exists (select 1 from public.products where slug = 'zman-beige' and active and collection = 'zman');

commit;

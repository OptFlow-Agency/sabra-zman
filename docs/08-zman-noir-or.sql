-- Conserver la fiche beige pour les commandes déjà enregistrées.
begin;

insert into public.products (slug, name, price, was_price, image, image2, active,
                             collection, description, alt, is_new, sort_order)
select 'zman-noir-or', 'Sac Z’man – Velours noir et or', price, was_price,
       '/assets/products/noir-or-1.webp', '/assets/products/noir-or-2.webp', true,
       collection, 'Sac de soirée en velours noir à motifs dorés, avec un fermoir métallique doré et une doublure beige à poche intérieure.',
       'Sac Z’man noir et doré avec sa chaîne', is_new, sort_order
from public.products where slug = 'zman-beige' and collection = 'zman'
on conflict (slug) do nothing;

insert into public.promo_code_products (code, product_slug)
select code, 'zman-noir-or' from public.promo_code_products where product_slug = 'zman-beige'
on conflict do nothing;

update public.products set active = false
where slug = 'zman-beige' and collection = 'zman'
and exists (select 1 from public.products where slug = 'zman-noir-or' and active and collection = 'zman');

commit;

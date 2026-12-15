-- =====================================================================
--  DRIP CARTEL — starting catalogue.  Run after schema.sql.
--  Re-running it is safe: it updates instead of duplicating.
-- =====================================================================

insert into public.products (id, name, category, description, price_cents, tag, is_limited, sort_order, image_path) values
 ('beanie',  'DC Beanie',            'headwear',    'Knit beanie · embroidered DC logo',                 8000,  '',           false, 10, null),
 ('jacket',  'DC Tracksuit Jacket',  'tops',        'Zip jacket · contrast piping · DC logo',            50000, 'New',        false, 20, null),
 ('pants',   'DC Tracksuit Pants',   'bottoms',     'Matching tracksuit · DC logo',                      60000, 'New',        false, 30, null),
 ('denimjkt','DC Denim Jacket',      'tops',        'Crop-top jacket · DC design',                      55000, '',           false, 40, null),
 ('cargo',   'DC Logo Cargo Pants',  'bottoms',     'Relaxed cargo fit · DC logo',                      55000, '',           false, 50, null),
 ('denimset','DC Set: Crop-Top Shirt + Pants','sets','Crop-top shirt and pants set',                   100000,'Save R30',    true,  60, null),
 ('tee',     'DC Logo Tee',          'tops',        'Cotton tee · DC print',                            25000, '',           false, 70, null),
 ('croptee', 'DC Crop Top T-Shirt',  'tops',        'Short-sleeve crop tee · DC logo',                 18000, '',           false, 75, null),
 ('cap',     'DC Cap',               'headwear',    'Embroidered DC cap · adjustable fit',              12000, '',           false, 80, null),
 ('hoodie',  'DC Hoodie',            'tops',        'Fleece hoodie · DC logo',                          30000, '',           false, 90, null),
 ('hoodie-trackpants','DC Hoodie + Trackpants','sets','Matching hoodie and trackpants set',              55000, 'Save R80',   false, 100, null),
 ('bag',     'DC Crossbody Bag',     'accessories', 'DC crossbody bag',                                 18000, '',           false, 110, null)
on conflict (id) do update set
  name = excluded.name, category = excluded.category, description = excluded.description,
  price_cents = excluded.price_cents, tag = excluded.tag, is_limited = excluded.is_limited,
  sort_order = excluded.sort_order;

-- clothing sizes
insert into public.product_variants (product_id, size, stock)
select p.id, s.size, 12
from public.products p
cross join (values ('S'),('M'),('L'),('XL'),('Other')) as s(size)
where p.category in ('tops','bottoms','sets')
on conflict (product_id, size) do nothing;

-- one-size items
insert into public.product_variants (product_id, size, stock)
select p.id, 'One size', 25
from public.products p
where p.category in ('headwear','accessories')
on conflict (product_id, size) do nothing;

-- =====================================================================
--  MAKE YOURSELF AN ADMIN
--  Sign up on the site first, then run this with your email:
--
--    update public.profiles set is_admin = true where email = 'you@dripcartel.co.za';
-- =====================================================================

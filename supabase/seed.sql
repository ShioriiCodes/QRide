insert into products (owner_id, category, name, description, price, image_url, is_available)
select id, 'food', 'Chicken Adobo Meal', 'Home-style adobo rice meal', 95.00, '', true
from profiles where role = 'business_owner'
limit 1;

insert into products (owner_id, category, name, description, price, image_url, is_available)
select id, 'hardware', 'PVC Pipe 1m', 'Durable 1-inch PVC pipe', 140.00, '', true
from profiles where role = 'business_owner'
limit 1;

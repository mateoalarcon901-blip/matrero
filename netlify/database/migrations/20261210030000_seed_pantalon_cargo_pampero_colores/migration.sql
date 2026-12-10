INSERT INTO "products" ("name", "description", "category", "price", "compare_price", "sizes", "colors", "images", "available", "featured")
SELECT
  'Pantalón cargo Pampero',
  'Pantalón cargo Pampero, resistente y cómodo para el trabajo o el día a día. Bolsillos cargo laterales y amplios bolsillos delanteros y traseros. Disponible en negro, azul marino, beige y verde.',
  'Pantalones',
  58000,
  0,
  ARRAY['S','M','L','XL','XXL']::text[],
  ARRAY['Negro','Azul marino','Beige','Verde']::text[],
  ARRAY[
    '/productos/pantalon-cargo-pampero-negro-1.jpg',
    '/productos/pantalon-cargo-pampero-negro-2.jpg',
    '/productos/pantalon-cargo-pampero-negro-3.jpg'
  ]::text[],
  true,
  true
WHERE NOT EXISTS (SELECT 1 FROM "products" WHERE "name" = 'Pantalón cargo Pampero');

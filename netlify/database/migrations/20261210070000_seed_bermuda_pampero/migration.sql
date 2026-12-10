INSERT INTO "products" ("name", "description", "category", "price", "compare_price", "sizes", "colors", "images", "available", "featured")
SELECT
  'Bermuda cargo Pampero',
  'Bermuda cargo Pampero de gabardina, resistente y fresca para el trabajo o el día a día. Bolsillos cargo laterales con tapa y botón. Disponible en azul marino y beige.',
  'Pantalones',
  58000,
  0,
  ARRAY['38','40','42','44','46','48','50','52','54','56','58','60']::text[],
  ARRAY['Azul marino','Beige']::text[],
  ARRAY['/productos/bermuda-pampero-azul-marino.jpg','/productos/bermuda-pampero-beige.png']::text[],
  true,
  true
WHERE NOT EXISTS (SELECT 1 FROM "products" WHERE "name" = 'Bermuda cargo Pampero');

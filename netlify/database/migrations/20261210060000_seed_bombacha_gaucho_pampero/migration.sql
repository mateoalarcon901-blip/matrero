INSERT INTO "products" ("name", "description", "category", "price", "compare_price", "sizes", "colors", "images", "available", "featured")
SELECT
  'Bombacha de gaucho Pampero',
  'Bombacha de campo Pampero de gabardina, cómoda y resistente para el trabajo rural o el día a día. Pinzas delanteras, bolsillos laterales y puños con botón en el tobillo. Disponible en beige, negro y verde.',
  'Bombachas de campo',
  40000,
  0,
  ARRAY['38','40','42','44','46','48','50','52','54','56','58','60']::text[],
  ARRAY['Beige','Negro','Verde']::text[],
  ARRAY[
    '/productos/bombacha-gaucho-pampero-beige.jpg',
    '/productos/bombacha-gaucho-pampero-negro.jpg',
    '/productos/bombacha-gaucho-pampero-verde.jpg'
  ]::text[],
  true,
  true
WHERE NOT EXISTS (SELECT 1 FROM "products" WHERE "name" = 'Bombacha de gaucho Pampero');

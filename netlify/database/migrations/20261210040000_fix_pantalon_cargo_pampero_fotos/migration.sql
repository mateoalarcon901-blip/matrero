UPDATE "products"
SET
  "images" = ARRAY[
    '/productos/pantalon-cargo-pampero-clasico-negro.jpg',
    '/productos/pantalon-cargo-pampero-clasico-azul-marino.jpg',
    '/productos/pantalon-cargo-pampero-clasico-beige.jpg',
    '/productos/pantalon-cargo-pampero-clasico-verde.jpg'
  ]::text[],
  "colors" = ARRAY['Negro','Azul marino','Beige','Verde']::text[],
  "description" = 'Pantalón cargo Pampero de gabardina, resistente y cómodo para el trabajo o el día a día. Bolsillos cargo laterales con tapa, bolsillo portaobjetos delantero y refuerzos en las rodillas. Disponible en negro, azul marino, beige y verde.'
WHERE "name" = 'Pantalón cargo Pampero';

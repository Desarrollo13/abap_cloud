CLASS zcr_class_art_001 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcr_class_art_001 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  data it_art TYPE STANDARD TABLE OF zcr_tab_Art.

  it_art = VALUE #(
  ( client = sy-mandt id_art = 1 descr = 'Mini colres' descr2 = 'Un mini estuche, con mini coleres' color = 'varios' piezas = 12 stock = 10
  url = 'https://lalibreria.mx/cdn/shop/products/la-libreria-mini-colores-estuche-01_700x.jpg?v=1676577703' )
  ( client = sy-mandt id_art = 2 descr = 'Mini colres' descr2 = 'Un mini estuche, con mini coleres' color = 'varios' piezas = 1 stock = 100
  url = 'https://lalibreria.mx/cdn/shop/products/la-libreria-mini-colores-estuche-01_700x.jpg?v=1676577703' )




  ).


  INSERT zcr_tab_Art FROM TABLE @it_art.
  IF sy-subrc = 0.
    out->write( 'Insert successful' ).
   else.
   out->write( 'Insert wrong' ).
   ENDIF.




  ENDMETHOD.
ENDCLASS.

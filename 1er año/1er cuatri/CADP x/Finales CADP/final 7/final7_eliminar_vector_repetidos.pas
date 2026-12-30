program final_7_eliminar_vector_repetidos;
type
    rango: 1..1000;

    factura = record
        num: integer;
        cod: rango;
        monto: real;
    end;

    vector = array[rango] of factura;

procedure eliminarOptimo(var v: vector; var dimL: integer; codEliminar: integer; var suma: real);
var
  i, posEscritura: integer;
begin

  suma := 0;
  posEscritura := 1; { Este índice solo avanza cuando ME QUEDO con la factura }

  for i := 1 to dimL do begin
    if (v[i].cod <> codEliminar) then begin
      { Si NO es de la sucursal, la guardo en la nueva posición válida }
      v[posEscritura] := v[i];
      posEscritura := posEscritura + 1;
    end
    else begin
      { Si SÍ es de la sucursal, la acumulo (y como posEscritura no avanza, se va a sobreescribir luego) }
      suma := suma + v[i].monto;
    end;
  end;

  { Actualizo la dimensión lógica. Le resto 1 porque posEscritura quedó un paso adelantado }
  dimL := posEscritura - 1; 
end;

procedure procesar(var v: vector; diml: integer);
var
    suma: real;
    cod: integer;
begin
    writeln('ingrese cod');
    readln(cod);
    if(cod>0 and cod<6)then begin
        eliminarOptimo(v, diml, cod, suma);
        writeln('El monto total de las facturas de la sucursal ', cod, 'es ', suma:0:2);
    end
        else
            writeln('sucursal invalida.');
end;

var
    v:vector;
begin
    inicializarVector(v); // se dispone
    cargarVector(v,diml); // se dispone
    procesar(v,diml);
end.
:100:
Haz clic para reaccionar
:thumbsup:
Haz clic para reaccionar
:thumbsdown:
Haz clic para reaccionar
Añadir reacción
Responder
Reenviar
Más

Enviar mensaje a Sala de estudio 1



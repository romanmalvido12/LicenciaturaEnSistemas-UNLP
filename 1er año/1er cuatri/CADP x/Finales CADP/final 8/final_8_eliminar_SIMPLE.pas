program cadp_finalEliminarEmpleados;
type

    empleado = record
        ap: string;
        dni: integer;
        sueldo:real
    end;

    vector = array[1..1000] of empleado;

procedure eliminarElemento(var v:vector; var dimL:integer; dni integer;);
var
    i: integer;
begin
    i:=1;
    while(i<=dimL and v[i].dni<dni)do
    begin
        i:= i+1;
    end;
    dimL:= i - 1;
end;

procedure procesar(var v:vector; var dimL:integer);
var
    dni: integer;
begin
    readln(dni);
    while(dni<>0)do begin
        eliminarElemento(v,dimL,dni)
        readln(dni);
    end;
end;

var
    v:vector;
    dimL: integer; // se dispone
begin
    inicializarVector(v); // se dispone
    procesar(v,dimL);
end

// eliminar en una lista
program final_7;
type
rango: 1..5;

factura = record
    num: integer;
    cod: rango;
    monto: real;
end;

lista = ^nodo;
nodo = record
    dato: factura;
    sig:lista;
end;

procedure crearLista(var l: lista); // se dispone

procedure eliminar(var pri: lista; cod: integer; var suma: real);
var
    act, ant: lista;
begin
    suma:= 0;
    act:= pri; // nos posicionamos al principio de la lista
    ant:= nil;
    while(act<>nil)do begin
        if(act^.dato.cod <> cod)then begin
            ant:= act;
            act:= act^.sig
        end
        else begin
            suma:= act^.dato.monto;
            if(act = pri)then begin
                pri:= pri^.sig
                dispose(act);
                act:= pri;
            end
            else begin
                ant^.sig:= act^.sig;
                dispose(act);
                act:= ant^.sig;
            end;
        end;
    end;
end;

procedure procesar(var l: lista);
var
    suma: real;
    cod: integer;
begin
    writeln('ingrese cod');
    readln(cod);
    if (cod > 0 and cod < 6) then begin
        eliminar(l, cod, suma);
        writeln('El monto total de las facturas de la sucursal ', cod, 'es ', monto:0:2);
    end
    else
        writeln('sucursal invalida.');
end;

var
    l:lista;
begin
    l:= nil;
    crearLista(l);
    procesar(l);
end.

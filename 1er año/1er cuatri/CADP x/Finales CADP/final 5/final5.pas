//esta solucion esta mal porque guarda en memoria un vector y podria ir informando el codigo y su cantidad a medida que salgo del while mas chico sin guardar en ningun vector

program final_5;
type

rango_codTema = 1..15;

vector = array[rango_codTema] of integer;

prestamo = record
	codTema: rango_codTema;
	fecha: string;
	codLibro: integer;
end;

lista = ^nodo;
nodo = record
	dato: prestamo;
	sig: lista;
end;

procedure cargarLista (var l: lista);   //se dispone
begin
end;

procedure inicializarV (var v: vector);
var
i: integer;
begin
for i:= 1 to 15 do
	v[i]:= 0;
end;

procedure actualizarV (var v: vector; i: rango_codTema; cant: integer);
begin
v[i]:= cant;
end;

procedure recorrerLista (l: lista; var v: vector);
var
temaMax, actual: rango_codTema;
cantTemaMax,cont: integer;
begin
inicializarV(v);
cantTemaMax:= -1;
	while (l <> nil) do begin
		actual:= l^.dato.codTema;
		cont:= 0;
		while (l <> nil) and (l^.dato.codTema = actual) do begin
			cont:= cont + 1;
			l:= l^.sig;
		end;
		
		actualizarV(v,actual,cont);
		
		if (cont > cantTemaMax) then begin
			cantTemaMax:= cont;
			temaMax:= actual;
		end;
		
	end;
writeln('El codigo de tema con mas prestamos es: ', temaMax, ' con la cantidad de: ',cantTemaMax);
end;

//PP
var
l: lista;
v: vector;
BEGIN
l:=nil;
cargarLista(l);   //se dispone
recorrerLista(l,v);
END.


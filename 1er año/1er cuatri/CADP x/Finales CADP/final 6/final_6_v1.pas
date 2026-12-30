// VERSION 1: ignoro el enunciado por completo y no veo que la info se lee ordenada por nombre de rubro
// Esto quiere decir que no debo buscar en la lista el nombre del rubro

program final_6;
type

producto = record
	codigo: integer;
	rubro: string;
	stock: integer;
end;

datoL = record
	rubro: string;
	cantProductos: integer;
	stock: integer;
end;

lista = ^nodo;
nodo = record
	dato: datoL;
	sig: lista;
end;

procedure leer (var p: producto);
begin
readln(p.codigo);
if (p.codigo <> -1) then begin
readln(p.rubro);
readln(p.stock);
end;
end;

procedure agregarAdelante (var l: lista; p: producto);
var
nue: lista;
begin
new(nue);

nue^.dato.rubro:= p.rubro;
nue^.dato.cantProductos:= 1;
if (p.stock <> 0) then
	nue^.dato.stock:= p.stock
else
	nue^.dato.stock:= 0;

nue^.sig:= l;
l:= nue;
end;

procedure recorroLista (var l: lista; p: producto);
var
encontre: boolean;
aux: lista;
begin
encontre: false;
aux:= l;
	while (aux <> nil) and (~encontre) do begin
		if (p.rubro = aux^.dato.rubro) then
			encontre = true;
	end;

	if (encontre) then begin
		aux^.dato.cantProductos:= aux^.dato.cantProductos + 1;
		aux^.dato.stock:= aux^.dato.stock + p.stock;
	end
	else begin
		agregarAdelante(l,p);
	end;
end;

procedure cargarLista (var l: lista);
var
p: producto;
begin
leer(p);
	while (p.codigo <> -1) do begin
		recorroLista(p);
		leer(l,p);
	end;
end;

// PP 
var
l: lista;
BEGIN
l:= nil;
cargarLista(l);
END.


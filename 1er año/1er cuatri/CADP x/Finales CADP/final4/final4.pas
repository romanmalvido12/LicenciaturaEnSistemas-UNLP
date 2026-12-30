program final_4;
type

pelicula = record
	numero: integer;
	titulo: string;
	genero: string;
	director: string;
end;

datoL = record
	director: string;
	cantidad: integer;
end;

lista = ^nodo;
nodo = record
	dato: datoL;
	sig: lista;
end;

procedure agregarAdelante (var l: lista; n: string);
var
nue: lista;
begin
new(nue);
nue^.dato.director:= n;
nue^.dato.cantidad:= 1;
nue^.sig:= l;
l:= nue;
end;

procedure leo (var p: pelicula);
begin
readln(p.numero);
	if (p.numero <> 0) then begin
		readln(p.titulo);
		readln(p.genero);
		readln(p.director);
	end;
end;

procedure recorro (var l: lista; n: string);
var
aux: lista;
encontrado: boolean;
begin
encontrado:= false;
aux:= l;
	while (aux <> nil) and (encontrado = false) do begin
		if (aux^.dato.director = n) then begin
			aux^.dato.cantidad:= aux^.dato.cantidad + 1;
			encontrado:= true
		end;
		aux:= aux^.sig;
	end;
if (encontrado = false) then
	agregarAdelante(l,n);
end;

procedure leer (var l: lista);
var
p: pelicula;
begin
leo(p);
	while (p.numero <> 0) do begin
		recorro(l,p.director);
		leo(p);
	end;
end;

// PP
var
l: lista;
BEGIN
l:= nil;
leer(l);
END.


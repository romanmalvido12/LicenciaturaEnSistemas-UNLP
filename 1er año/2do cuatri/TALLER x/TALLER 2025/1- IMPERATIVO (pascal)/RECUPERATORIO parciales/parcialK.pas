program parcialK;
type
datoL2 = record
	codAut: integer;
	cantidad: integer;
end;

lista2 = ^nodoL2;
nodoL2 = record
	dato: datoL2;
	sig: lista2;
end;



datoL = record
	ISBN: integer;
	anio: integer;
	codGenero: integer;
end;

lista = ^nodoL;
nodoL = record
	dato: datoL;
	sig: lista;
end;

datoA = record
	autor: integer;
	L: lista;
end;

arbol = ^nodoA;
nodoA = record
	dato: datoA;
	HD: arbol;
	HI: arbol;
end;

libro = record
	ISBN: integer;
	anio: integer;
	codAutor: integer;
	codGenero: integer;
end;

procedure agregarAdelante2 (var L: lista2; li: datoL2);
var
aux: lista2;
begin
	 new(aux);
	 aux^.dato.codAut:= li.codAut;
	 aux^.dato.cantidad:= li.cantidad;
	 aux^.sig:= L;
	 L:= aux;
end;

procedure agregarAdelante (var L: Lista; li: datoL);
var
aux: lista;
begin
	 new(aux);
	 aux^.dato.ISBN:= li.ISBN;
	 aux^.dato.anio:= li.anio;
	 aux^.dato.codGenero:= li.codGenero;
	 aux^.sig:= L;
	 L:= aux;
end;

procedure crearArbol (var a: arbol ; l:libro);
var
li: datoL;
begin
li.ISBN:= l.ISBN;
li.anio:= l.anio;
li.codGenero:= l.codGenero;
if (a = nil)then begin
	new(a);
	a^.dato.autor:= l.codAutor;
	a^.dato.L:= nil;
	agregarAdelante(a^.dato.L,li);
	a^.HD:= nil;
	a^.HI:= nil;
end
else if (a^.dato.autor = l.codAutor) then
		agregarAdelante(a^.dato.L,li)
	else if (a^.dato.autor < l.codAutor) then
			crearArbol(a^.HD,l)
		else
			crearArbol(a^.HI,l);
end;

procedure leerLibro (var l: libro);
begin
	readln(l.ISBN);
	if (l.ISBN <> 0) then begin
		readln(l.anio);
		readln(l.codAutor);
		readln(l.codGenero);
	end;
end;

procedure moduloA (var a: arbol);
var
l: libro;
begin
leerLibro(l);
	while (l.ISBN <> 0) do begin
		crearArbol(a,l);
		leerLibro(l);
	end;
end;

function recorroL (l: lista): integer;
var
cont: integer;
begin
cont:= 0;
	while (l <> nil) do begin
		cont:= cont + 1;
		l:= l^.sig;
	end;
recorroL:= cont;
end;

procedure moduloB (a: arbol; cod: integer; var L2: lista2);
var
rAux: datoL2;
begin
if (a <> nil) then begin
	moduloB(a^.HI,cod,L2);
		if (a^.dato.autor > cod) then begin
			rAux.cantidad:= recorroL(a^.dato.L);
			rAux.codAut:= a^.dato.autor;
			agregarAdelante2(L2,rAux);
		end;
	moduloB(a^.HD,cod,L2);
	end;
end;

// PP
var
a: arbol;
codigo: integer;
l2: lista2;
begin
a:= nil;
l2:= nil;
moduloA(a);
readln(codigo);
moduloB(a,codigo,L2);
end.

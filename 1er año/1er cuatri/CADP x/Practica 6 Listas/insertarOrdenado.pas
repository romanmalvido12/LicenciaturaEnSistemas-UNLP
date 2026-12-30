program insertarOrdenado;
type
jugador = record                      
	dni: integer;
	nonyAp: string[30];
	altura: integer;
end;

lista = ^nodo;
nodo = record               
	dato: jugador;
	sig: lista;
end;

procedure leerJugador (var J : jugador);
begin
writeln('DNI'); readln(j.dni);
	if (j.dni <> 0) then begin
		writeln('NOMBRE'); readln(j.nonyAp);
		writeln('ALTURA'); readln(j.altura);
	end;
end;


procedure cargarLista (var l : lista);
var
j: jugador;
ult: lista;
begin
leerJugador(j);
while (j.dni <> 0) do begin
	agregarAtras(l,ult,j);
	leerJugador(j);
end;


procedure insertarOrdenado (var L : lista; j : jugador);
var
nue: lista;          //nuevo nodo
act, ant: lista;     //punteros
begin
new(nue);
nue^.dato:= j;
act:= L;             //act y ant siempre se inicializan en el principio de la lista (L)
ant:= L;
while (act <> nil) and (j.altura > act^.dato.altura) do begin    //act <> nil quiere decir: (Mientras que la lista no este vacia/sea el final de la lista) YYY (la altura ingresada sea mayor que la del puntero actual)
	ant:= act;
	act:= act^.sig;
end;
if (act = ant) then  // 0 o 1 elemento en la lista
	L:= nue;
else   				 // 2 elementos o más
	ant^.sig:= nue;
nue^.sig:= act;
end;
// PP
var
L : lista;
begin
L:= nil;
cargarLista(L);
end.

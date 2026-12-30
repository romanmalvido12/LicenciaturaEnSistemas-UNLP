program agregarAtras;
type
jugador = record                      //lista de registros
	dni: integer;
	nonyAp: string[30];
	altura: integer;
end;

lista = ^nodo;                       //lista solo es un puntero al primer nodo, luego sig contiene la direccion del siguiente nodo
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

procedure agregarAtras (var ult,L : lista; J : jugador);
var
nue: lista;
begin
new(nue);
nue^.dato:= j;
nue^.sig:= nil;
if (L = NIL) then        // Si L es nil (o sea, no hay nodos todavia) entoces L, que siempre apunta al primer nodo, pasa a apuntar a NUE (primer nodo).
	L:= nue
else
	ult^.sig:= nue;      // Si la lista ya tiene nodos entonces el campo sig del ultimo nodo leido deja de ser NIL (final de la lista) y pasa a ser el anteultimo, por lo que debe contener la direccion de este nuevo nodo en sig.
ult:= nue;               // Por ultimo, siempre al leer un nuevo nodo, debo avisarle al puntero ult que este es el ultimo leido (nue).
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
end;
//PP
var
L : lista;
begin
L:= nil;
cargarLista(L);
end.

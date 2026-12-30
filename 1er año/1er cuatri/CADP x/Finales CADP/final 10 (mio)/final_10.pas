{La Organización de Naciones Unidas *dispone de una lista* con todos los países del mundo. De cada país conoce su código y la población 
(cantidad de habitantes) *de cada uno* de sus estados y provincias (a lo sumo 100).
La lista de países se encuentra ordenada por código de país.
a. Realizar un *módulo* que reciba la población de los estados de un país, y calcule la *población total* de dicho país.
b. Realizar un *módulo* que reciba la lista de países, y retorne una estructura de datos con la *población total de cada uno de los* 100 países con más habitantes.
c. Realizar un programa que imprima la *cantidad total* de habitantes entre los 100 países con mayor cantidad de habitantes.}

program final_10;
type

vector = array[1..100] of integer;

datov2 = record
	pais: integer;
	totalHabitantes: integer;
end;

vector2 = array[1..100] of datov2;


pais = record
	codigo: integer;
	provincias: vector;
end;

lista = ^nodo;
nodo = record
	dato: pais;
	sig: lista;
end;

procedure cargarLista (var l: lista);
begin
end;

// b. Realizar un *módulo* que reciba la lista de países, y retorne una estructura de datos con la *población total de cada uno de los* 100 países con más habitantes.

function minimoV (v: vector2; var pos: integer): integer;
var
i,min: integer
begin
min:= 9999;
	for i:= 1 to 100 do begin
		if (v[i].totalHabitantes < min) then begin
			min:= v[i].totalHabitantes;
			pos:= i;
		end;
	end;
minimoV:= min;
end;



function moduloA (v: vector): integer;
var
i,A: integer;
begin
A:= 0;
for i:= 1 to 100 do
	A:= A + v[i];
moduloA:= A;
end;

procedure moduloB (l: lista; var v2: vector2);
var
pos: integer;
begin

	while (l <> nil) do begin
		pos:= 0;
		if (moduloA(l^.dato.provincias) > minimoV(v2,pos)) then begin
			v2[pos].pais:= l^.dato.codigo;
			v2[pos].totalHabitantes:= moduloA(l^.dato.vector);
		end;
		l:= l^.sig;
	end;
end;

procedure inicializarV (var v: vector2);
var
i: integer;
begin
for i:= 1 to 100 do begin
	v[i].pais:= -1;
	v[i].totalHabitantes:= 0;
end;	
end;

// c. Realizar un programa que imprima la *cantidad total* de habitantes entre los 100 países con mayor cantidad de habitantes.}

procedure moduloC (l: lista);
var
v2: vector2;
total,i: integer
begin
inicializarV(v2);
total:= 0;
moduloB(l,v2);
	for i:= 1 to 100 do begin
		total:= total  + v2[i].totalHabitantes;
	end;
	write(total);
end;

// PP
var
l: lista;
BEGIN
cagarLista(l); // se dispone
moduloC(l);
END.

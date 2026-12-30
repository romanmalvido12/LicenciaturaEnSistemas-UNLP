{Una empresa desarrolladora de juegos para teléfonos celulares con Android dispone de información de
todos los dispositivos que poseen sus juegos instalados. De cada dispositivo se conoce la versión de
Android instalada, el tamaño de la pantalla (en pulgadas) y la cantidad de memoria RAM que posee
(medida en GB). La información disponible se encuentra ordenada por versión de Android. Realizar un
programa que procese la información disponible de todos los dispositivos e informe:
a. La cantidad de dispositivos para cada versión de Android.
b. La cantidad de dispositivos con más de 3 GB de memoria y pantallas de a lo sumo a 5 pulgadas.
c. El tamaño promedio de las pantallas de todos los dispositivos.}

program punto10;
type

telefono = record
	android: integer;
	pulgadas: real;
	ram: integer;
end;

lista = ^nodo;  // se dispone
nodo = record
	dato: telefono;
	sig: lista;
end;

procedure crearLista (var l: lista); // se dispone
begin
end;

//a. La cantidad de dispositivos para cada versión de Android.
//b. La cantidad de dispositivos con más de 3 GB de memoria y pantallas de a lo sumo a 5 pulgadas.
//c. El tamaño promedio de las pantallas de todos los dispositivos.}
procedure recorro (l: lista);
var
cont: integer;
act: integer;
contB: integer;
pulgadasTotal,x: real;
contTotal: integer;
begin
contTotal:= 0;
contB:= 0;
pulgadasTotal:= 0.0;
while (l <> nil) do begin
	cont:= 0;
	act:= l^.dato.android;
	while (l <> nil) and (l^.dato.android = act) do begin
		cont:= cont + 1;
		contTotal:= contTotal + l^.dato.pulgadas;
		pulgadasTotal:= pulgadasTotal + l6;
		if ((l^.dato.ram > 3) and (l^.dato.pulgadas =< 5)) then
			contB:= contB + 1;
		l:= l^.sig;
	end;
	writeln('El android modelo ', act, ' tiene esta cantidad de telefonos: ', cont);
end;
x:= pulgadasTotal / contTotal;
writeln('El promedio de las pantallas en pulgadas es de: ', x);
writeln('La cantidad de dispositivos con mas de 3 gb de ram y 5 pulgadas o menos es de: ', contB);
end;

// PP
var
l: lista;
BEGIN
l:= nil;
crearLista(l);	// se dispone
recorro(l);
END.


																																																																			{
CADP 2023-Parcial - Segunda Fecha - 01/07/2023 - TEMA 1-8:00 AM

El productor musical Bizarrap organiza sesiones musicales con diferentes artistas. Implementar un programa que lea y almacene información de dichas sesiones.
De cada sesión se lee: título de sesión, nombre del artista, género musical (1: Trap Latino, 2: Reggaeton 3: Urban, 4: Electrónica, 5: Pop Rap) y cantidad de
visualizaciones en YouTube. 
La lectura finaliza cuando se lee la sesión del artista con nombre "Peso Pluma", la cual debe procesarse. 
La información debe quedar almacenada en una estructura de datos ordenada por título de sesión de forma ascendente.
Una vez leida y almacenada la información, se pide:


A. Informar los dos códigos de género musical con mayor cantidad de visualizaciones en YouTube.

// 2 codigos maximos y 2 visualizaciones maximas

B. Informar la cantidad de sesiones del género "Reggaeton" cuya cantidad de visualizaciones contiene la misma cantidad de dígitos pares que impares.

// if genero = reggaeton then. Necesito modulo de digitos pares e impares para las vistas.    -contador de +1

C. COMPLETO: Realizar un módulo que reciba un título de sesión y elimine dicha sesión de la estructura. El titulo de sesión puede no existir. 
(" El titulo de sesión puede no existir" = boolean de control)
Invocar el módulo desarrollado en el programa principal con un título leído por teclado.																																													}

// 

program parcial_4;
type
rango_genero = 1..5;

lista = ^nodo;
nodo = record
	dato: sesion;
	sig: lista;
end;

sesion = record
	titulo: string;
	artista: string;
	genero: rango_genero;
	vistas: integer;
end;

procedure leerDatos (var s : sesion;);
begin
readln(s.titulo);readln(s.artista);readln(s.genero);readln(s.vistas);
end;

procedure insertarOrdenado (var L : lista; R : sesion);
var
nue, ant, act: lista;
begin
new(nue);
ant:= L;
act:= L;
nue^.dato:= R;
	while (act <> nil) and (R.titulo > act^.dato.titulo) do begin;     //se recorre con ACT y tmb comparo con act  //ASCENDENTE: si el reg q lei es mayor sigo recorriendo porq no encontre la posicion todav
		ant:= act;
		act:= act^.sig;
	end;
	if (L = nil) then
		L:= nue;                                                       //L pasa a ser nue
	else
		ant^.sig:= nue;											       //encontre la posicion de nue (entre varios nodos) asi que el ant^.sig es igual a nue
nue^.sig:= act;														   //nue^.sig pasa a ser actual
end;





procedure maximos (var gm1,gm2 : rango_genero; var vm1,vm2: integer; genero: rango_genero; vistas : integer);
begin
	if (vistas > vm1) then begin
		vm2:= vm1;
		gm2:= gm1;
		vm1:= vistas;
		gm1:= genero;
	end
	else if (vistas > vm2) then begin
		vm2:= vistas;
		gm2:= genero;
	end;
end;

function digitos (nro : integer): boolean;
var
pares,impares: integer;
begin
pares:= 0;
impares:= 0;
	while (nro > 0) then begin
		dig:= nro mod 10;
			if (dig mod 2 = 0) then
				pares:= pares + 1;
			else
				impares:= impares + 1;
		nro:= nro div 10;
	end:
digitos:= (pares = impares);
end;



procedure recorrerLista (l : lista;);
var
gMax1, gMax2:= rango_genero;
visMax1, visMax2, contB:= integer;
begin
visMax1:= 0;
visMax2:= 0;
contB:= 0;
	while (l <> nil) do begin
		actualizarMaximos(gMax1,gMax2,visMax1,visMax2,l^.dato.genero, l^.dato.vistas);
		if (l^.dato.genero = 2) then begin
			if (digitos(l^.dato.vistas))then
				contB:= contB + 1;
		end;
	l := l^.sig
	end;
writeln('El numero de sesiones de reggaeton q sus vistas estan compuestas por iguales cantidades de dig pares e impares fue de: ',contB);
writeln('El genero mas escuchado es: ', gMax1,'con estas vistas: ',visMax1, 'y el segundo mas escuchado es el: ',gMax2, 'con estas vistas: ', visMax2); // A
end;

procedure cargarLista (var l : lista; );
var
r: sesion;
begin
	repeat
		leerDatos(r);
		insertarOrdenado(l,r);
	until (r.artista = 'Peso Pluma');
end;

procedure tituloAeliminar (var l : lista; titu : string);
var
act, ant: lista;
begin
act:= l;
	while (act <> nil) and (act^.dato.titulo <> titu) do begin
		ant:= act;
		act:= act^.sig;
	end;
	if (act <> nil) then begin
		if (act = l) then
			l:= l^.sig
		else 
			ant^.sig:= act^.sig;
		dispose(act);
	end;
end;

//PP
var
L: lista;
tituloAeliminar: string;
begin
L:= nil;
cargarLista(L);
recorrerLista(L);
writeln('Ingrese el titulo a eliminar');readln(tituloAeliminar);
eliminar(L,tituloAeliminar);
end.

{Una biblioteca nos ha encargado procesar la información de los préstamos realizados
durante el año 2021. De cada préstamo se conoce el ISBN del libro, el número de socio,
día y mes del préstamo y cantidad de días prestados. Implementar un programa con:
  A- Un módulo que lea préstamos y retorne 2 estructuras de datos con la información de
	los préstamos. La lectura de los préstamos finaliza con ISBN 0. Las estructuras deben
	ser eficientes para buscar por ISBN.
	  i. En una estructura cada préstamo debe estar en un nodo. Los ISBN repetidos
		insertarlos a la derecha.
	  ii. En otra estructura, cada nodo debe contener todos los préstamos realizados al ISBN.
		(prestar atención sobre los datos que se almacenan).}

program pr4pu4;
type
datoA3 = record
	isbn: integer;
	cant: integer;
end;

arbol3 = ^nodoA3;
nodoA3 = record
	dato: datoA3;
	HI: arbol3;
	HD: arbol3;
end;




prestamo = record
	isbn: integer;
	nroSocio: integer;
	dia: integer;
	mes: integer;
	cantidadDiasPrestado: integer;
end;

arbol1 = ^nodoA1;
nodoA1 = record
	dato: prestamo;
	HI: arbol1;
	HD: arbol1;
end;

prestamo2 = record
	nroSocio: integer;
	dia: integer;
	mes: integer;
	cantidadDiasPrestado: integer;
end;

lista = ^nodoL;
nodoL = record
	dato: prestamo2;
	sig: lista;
end;

datoA2 = record
	isbn: integer;
	l: lista;
end;

arbol2 = ^nodoA2;
nodoA2 = record
	dato: datoA2;
	HI: arbol2;
	HD: arbol2;
end;

procedure leo (var p: prestamo);
begin
readln(p.isbn);
	if (p.isbn <> 0) then begin
		readln(p.nroSocio);
		readln(p.dia);
		readln(p.mes);
		readln(p.cantidadDiasPrestado);
	end;
end;

procedure creoA1 (var a: arbol1; p: prestamo);
begin
	if (a = nil) then begin
		new(a);
		a^.dato:= p;
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if (a^.dato.isbn <= p.isbn) then
			creoA1(a^.HD,p)
		else 
			creoA1(a^.HI,p);
	end;
end;

procedure agregarAdelante (var l: lista; p: prestamo2);
var
nue: lista;
begin
new(nue);
nue^.dato:= p;
nue^.sig:= l;
l:= nue;
end;

procedure creoA2 (var a2: arbol2; isbn: integer; p: prestamo2);
begin
	if (a2= nil) then begin
		new(a2);
		a2^.dato.isbn:= isbn;
		a2^.dato.l:= nil;
		agregarAdelante(a2^.dato.l,p);
		a2^.HI:= nil;
		a2^.HD:= nil;
	end
	else begin
		if (a2^.dato.isbn = isbn) then begin
			agregarAdelante(a2^.dato.l,p);
		end
		else begin
			if (a2^.dato.isbn <= isbn) then
				creoA2(a2^.HD,isbn,p)
			else 
				creoA2(a2^.HI,isbn,p);
		end;
	end;
end;

procedure reasigno (var p2: prestamo2; p: prestamo);
begin
p2.nroSocio:= p.nroSocio;
p2.dia:= p.dia;
p2.mes:= p.mes;
p2.cantidadDiasPrestado:= p.cantidadDiasPrestado;
end;

procedure generarA1yA2 (var a: arbol1; var a2: arbol2);
var
p: prestamo;
p2: prestamo2;
begin
leo(p);
	while (p.isbn <> 0) do begin
		creoA1(a,p);
		reasigno(p2,p);
		creoA2(a2,p.isbn,p2);
		leo(p);
	end;
end;

//	Un módulo recursivo que reciba la estructura generada en i. y retorne el ISBN más grande.

function moduloB (a: arbol1): integer;
begin
	if (a = nil) then 
		moduloB:= -1
	else begin
		if (a^.HD <> nil) then
			moduloB:= moduloB(a^.HD)
		else
			moduloB:= a^.dato.isbn;
	end;
end;

//	Un módulo recursivo que reciba la estructura generada en ii. y retorne el ISBN más pequeño.

function moduloC (a: arbol2): integer;
begin
	if (a = nil) then
		moduloC:= 9999
	else begin
		if (a^.HI = nil) then
			moduloC:= a^.dato.isbn
		else
			moduloC:= moduloC(a^.HI);
	end;
end;

//	Un módulo recursivo que reciba la estructura generada en i. y un número de socio. El módulo debe retornar la cantidad de préstamos realizados a dicho socio.

function moduloD (a: arbol1; socio: integer): integer;
begin
	if (a <> nil) then begin
		if (a^.dato.nroSocio = socio) then
			moduloD:= 1 + moduloD(a^.HD,socio) + moduloD(a^.HI,socio)
		else
			moduloD:= moduloD(a^.HD,socio) + moduloD(a^.HI,socio);
	end
	else
		moduloD:= 0;
end;
// -----------


//	Un módulo que reciba la estructura generada en i. y retorne una nueva estructura ordenada ISBN, donde cada ISBN aparezca una vez junto a la cantidad total de veces que se prestó.   f)
// basicamente es crear otro arbol que solo tenga isbn y un contador que cuando se repite un isbn no crea un nodo sino que solo agrega 1 en cantidad




procedure armoA3 (var a3: arbol3; isbn: integer);
begin
	if (a3 = nil) then begin
		new(a3);
		a3^.dato.isbn:= isbn;
		a3^.dato.cant:= 1;
		a3^.HI:= nil;
		a3^.HD:= nil;
	end
	else begin
		if (a3^.dato.isbn = isbn) then
			a3^.dato.cant:= a3^.dato.cant + 1
		else begin
			if (a3^.dato.isbn < isbn) then
				armoA3(a3^.HD,isbn)
			else
				armoA3(a3^.HI,isbn);
		end
	end; 
end;


procedure recorroA1yHagoA3 (a1: arbol1; var a3: arbol3);
begin
	if (a1 <> nil) then begin
		armoA3(a3,a1^.dato.isbn);
		recorroA1yHagoA3(a1^.HI,a3);
		recorroA1yHagoA3(a1^.HD,a3);
	end;
end;


// PP
var
a1: arbol1;
a2: arbol2;
a3: arbol3;
maxisbn,socio,canPrestamos: integer; //a1
minisbn: integer; //a2
BEGIN
a1:= nil;
a2:= nil;
a3:= nil;
generarA1yA2(a1,a2);
maxisbn:= -1;
maxisbn:= moduloB(a1);
writeln('El isbn max del a1 es: ',maxisbn);
minisbn:= 9999;
minisbn:= moduloC(a2);
writeln('El isbn min del a2 es: ',minisbn);
canPrestamos:= 0;
readln(socio);
canPrestamos:= moduloD(a1,socio);
writeln('La cantidad de prestamos de ese socio ingresado es de: ',canPrestamos);
recorroA1yHagoA3(a1,a3);
END.


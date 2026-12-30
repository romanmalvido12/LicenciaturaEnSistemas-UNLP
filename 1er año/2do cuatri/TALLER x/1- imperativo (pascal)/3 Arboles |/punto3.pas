{a. Un módulo que lea información de los finales rendidos por los alumnos de la Facultad de
Informática y los almacene en una estructura de datos. La información que se lee es legajo,
código de materia, fecha y nota. La lectura de los alumnos finaliza con legajo 0. La estructura
generada debe ser eficiente para la búsqueda por número de legajo y para cada alumno deben
guardarse los finales que rindió en una lista.
b. Un módulo que reciba la estructura generada en a. y retorne la cantidad de alumnos con
legajo impar.
c. Un módulo que reciba la estructura generada en a. e informe, para cada alumno, su legajo y
su cantidad de finales aprobados (nota mayor o igual a 4).
c. Un módulo que reciba la estructura generada en a. y un valor real. Este módulo debe
retornar los legajos y promedios de los alumnos cuyo promedio supera el valor ingresado.}

program pr3pu2;
type

final = record
	legajo: integer;
	codigo: integer;
	fecha: string;
	nota: real;
end;

finalReducido = record
	codigo: integer;
	fecha: string;
	nota: real;
end;

lista = ^nodoL;
nodoL = record
	dato: finalReducido;
	sig: lista;
end;

datoA1 = record
	legajo: integer;
	l: lista;
end;

arbol1 = ^nodoA1;
nodoA1 = record
	dato: datoA1;
	HI: arbol1;
	HD: arbol1;
end;

legajoYpromedio = record
	legajo: integer;
	promedio: real;
end;

lista2 = ^nodoL2;
nodoL2 = record
	dato: legajoYpromedio;
	sig: lista2;
end;

procedure leoFinal (var f: final);
begin
read(f.legajo);
	if (f.legajo <> 0) then begin
		read(f.codigo);
		read(f.fecha);
		read(f.nota);
	end;
end;

procedure agregarAdelante (var l: lista; f: final); // recibe un final y lo reduce a final reducido
var
nue: lista;
begin
new(nue);
nue^.dato.codigo:= f.codigo;
nue^.dato.fecha:= f.fecha;
nue^.dato.nota:= f.nota;
nue^.sig:= l;
l:= nue;
end;

procedure creoArbol (var a: arbol1; f: final);
begin
	if (a = nil) then begin
		new(a);
		a^.dato.legajo:= f.legajo;
		a^.dato.l:= nil;
		agregarAdelante(a^.dato.l,f);
		a^.HI:= nil;
		a^.HD:= nil;
	end

	else begin
	
		if (a^.dato.legajo = f.legajo) then
			agregarAdelante(a^.dato.l,f)
		else begin
			if (a^.dato.legajo < f.legajo) then
				creoArbol(a^.HD,f)
			else
				creoArbol(a^.HI,f);
			end;
	end;
end;

procedure generarArbol (var a1: arbol1);
var
f: final;
begin
leoFinal(f);
	while (f.legajo <> 0) do begin
		creoArbol(a1,f);
		leoFinal(f);
	end;
end;

function impar (x: integer): boolean;
begin
impar:= not(x mod 2 = 0);
end;

// b. Un módulo que reciba la estructura generada en a. y retorne la cantidad de alumnos con legajo impar.
procedure moduloB (a1: arbol1; var b: integer); // recorrido total, si legajo (funcion) es true then b:= b + 1;
begin
	if (a1 <> nil) then begin
		moduloB(a1^.HI,b);
		if (impar(a1^.dato.legajo)) then
			b:= b + 1;
		moduloB(a1^.HD,b);
	end;
end;

function recorroL (l: lista): integer;
var
x: integer;
begin
x:= 0;
	while (l <> nil) do begin
		if (l^.dato.nota >= 4) then
			x:= x + 1;
		l:= l^.sig;
	end;
recorroL:= x;
end;

procedure informoC (a: arbol1);
var
x: integer;
begin
x:= recorroL(a^.dato.l);
writeln('El alumno con legajo: ', a^.dato.legajo, ' tiene esta cantidad de materias aprobadas: ', x);
end;

procedure moduloC (a1: arbol1);
begin
	if (a1 <> nil) then begin
		moduloC(a1^.HI);
		informoC(a1);
		moduloC(a1^.HD);
	end;
end;

function promedio (l: lista): real;
var
nota: real;
cont: integer;
begin
cont:= 0;
nota:= 0;
	while (l <> nil) do begin
		nota:= nota + l^.dato.nota;
		cont:= cont + 1;
		l:= l^.sig;
	end;
promedio:= (nota / cont);
end;

procedure agregarAdelante2 (var l: lista2; p: real; legajo: integer);
var
nue: lista2;
begin
new(nue);
nue^.dato.legajo:= legajo;
nue^.dato.promedio:= p;
nue^.sig:= l;
l:= nue;
end;

procedure sacoPromedioYagrego (a: arbol1; r: real; var l2: lista2);
var
prom: real;
begin
prom:= promedio(a^.dato.l);
	if (prom > r) then
		agregarAdelante2(l2,prom,a^.dato.legajo);
end;

procedure moduloD (a1: arbol1; r: real; var l2: lista2); 
begin
	if (a1 <> nil) then begin
		moduloD(a1^.HI,r,l2);
		sacoPromedioYagrego(a1,r,l2);
		moduloD(a1^.HD,r,l2);
	end;
end;

// PP
var
a1: arbol1;
b: integer;
r: real;
l2: lista2;
begin
a1:= nil;
generarArbol(a1);
b:= 0;
moduloB(a1,b);
writeln('La cantidad de alumnos con legajo impar es de: ', b);
moduloC(a1);
l2:= nil;
read(r);
moduloD(a1,r,l2);
end.




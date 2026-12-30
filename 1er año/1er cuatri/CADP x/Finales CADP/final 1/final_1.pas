{Una empresa dispone de la informacion de las asistencias de sus empleadps durante un periodo de tiempo. De cada empleado
se conoce: DNI, apellido y nombre, codigo de departamento en el que trabaja (1 a 100), fecha y si estuvo presente o no ese dia. 
(no todos los dias se pasa asistencia y los empleados pueden haber estado trabajando o haber faltado)
Esta estructura se encuentra ordenada por codigo de departamento. Se pide realizar un programa que informe el departamento con mas
empleados presentes durante el periodo evaluado por la empresa.}

// FINAL SEPTIEMBRE 2024

program final1;
type

rangoD = 1..100;

empleado = record
	dni: integer;
	nombre: string;
	codigoD: rangoD;
	fecha: string;
	presente: boolean;
end;

lista = ^nodo;
nodo = record
	dato: empleado;
	sig: lista;
end;

procedure cargarLista  (var l: lista);  // se dispone
begin
end;

procedure actualizarMax (var max: integer; cont: integer; var depMaximo: integer; act: integer);
begin

if (cont > max) then begin
	max:= cont;
	depMaximo:= act;
end;	
 
end;

procedure recorrerL (l: lista; var depMaximo: integer);
var
max,cont,act: integer;
begin
max:= -1;
	while (l <> nil) do begin
		act:= l^.dato.codigoD;
		cont:= 0;
		while (l <> nil) and (l^.dato.codigoD = act) do begin
			if (l^.dato.presente = true) then
				cont:= cont + 1;
			l:= l^.sig;
		end;
		actualizarMax(max,cont,depMaximo,act);
	end;
end;

// pp
var
l: lista;
depMaximo: integer;
begin
depMaximo:= -1;
l:= nil;
cargarLista(l);  // se dispone
recorrerL(l,depMaximo);
writeln('El departamento con mas empleados presentes fue el numero: ', depMaximo);
end.

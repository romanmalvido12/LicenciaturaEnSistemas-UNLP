{Realizar un programa que lea y almacene la información de productos de un supermercado. De cada
producto se lee: código, descripción, stock actual, stock mínimo y precio. La lectura finaliza cuando se
ingresa el código -1, que no debe procesarse. Una vez leída y almacenada toda la información, calcular
e informar:
a. Porcentaje de productos con stock actual por debajo de su stock mínimo.
b. Descripción de aquellos productos con código compuesto por al menos tres dígitos pares.
c. Código de los dos productos más económicos.}

program punto5;
type

producto = record
	codigo: integer;
	descripcion: string;
	stockAct: integer;
	stockMin: integer;
	precio: real;
end;

lista = ^nodo;
nodo = record
	dato: producto;
	sig: lista;
end;

procedure print (l: lista);
begin
	while (l <> nil) do begin
		writeln(l^.dato.codigo);
		writeln(l^.dato.descripcion);
		writeln(l^.dato.stockAct);
		l:= l^.sig;
	end;
end;

procedure agregarAdelante (var l: lista; P: producto);
var
nue: lista;
begin
new(nue);
nue^.dato:= P;
nue^.sig:= L;
L:= nue;
end;

procedure leo (var P: producto);
begin
writeln('Ingrese codigo: ');readln(P.codigo);
	if (P.codigo <> -1) then begin
		writeln('Ingrese descripcion: ');readln(P.descripcion);
		writeln('Ingrese stock ACTUAL: ');readln(P.stockAct);
		writeln('Ingrese stock MINIMO: ');readln(P.stockMin);
		writeln('Ingrese precio: ');readln(P.precio);
	end;
end;

procedure lectura (var L: lista);
var
p: producto;
begin
leo(p);
	while (p.codigo <> -1) do begin
		agregarAdelante(L,p);
		leo(p);
	end;	
end;

function tiene3Par (cod: integer): boolean;
var
dig,contador: integer;
begin
contador:= 0;
while (cod > 0) do begin
	dig:= cod mod 10;
	if (dig mod 2 = 0) then
		contador:= contador + 1;
	cod:= cod div 10;
end;
if (contador >= 3) then
	tiene3Par:= true
else
	tiene3Par:= false;
end;

procedure actualizoMin (c: integer; var m1: integer; var m2: integer);
begin
if (c < m1) then begin
	m2:=m1;
	m1:=c;
end
else if (c < m2) then
	m2:= c;
end;

procedure recorro (L: lista; var cantProdSinStock: integer; var prodTotal: integer; var codmin1: integer; var codmin2: integer);
begin
	while (l <> nil) do begin
		if (L^.dato.stockAct < L^.dato.stockMin) then
			cantProdSinStock:= cantProdSinStock + 1;
		prodTotal:= prodTotal + 1;
		if (tiene3Par(L^.dato.codigo)) then
			writeln('Hay un codigo con 3 dig par y esta es la descripcion: ', L^.dato.descripcion);
		actualizoMin(L^.dato.codigo,codmin1,codmin2);
		l:= l^.sig;
	end;
end;


function porcentaje (canti: integer; tot: integer): real;
begin
porcentaje:= ((canti / tot) * 100);
end;

// Programa principal
var
l: lista;
cantProdSinStock, prodTotal,codMin1,codMin2: integer;
BEGIN
codMin1:= 9999;
codMin2:= 9999;
l:= nil;
prodTotal:= 0;
cantProdSinStock:= 0;
lectura(l);
print(l);
recorro(l,cantProdSinStock,prodTotal,codMin1,codMin2);
writeln('El porcentaje de productos con menos productos en stock que el minimo es del: ', porcentaje(cantProdSinStock,prodTotal));
writeln('Los codigos con menor precio son: ', codMin1, ' y el otro es: ', codMin2);
END.

{Realizar un programa que lea y almacene la información de productos de un supermercado. De cada
producto se lee: código, descripción, stock actual, stock mínimo y precio. La lectura finaliza cuando se
ingresa el código -1, que no debe procesarse. Una vez leída y almacenada toda la información, calcular
e informar:


a. Porcentaje de productos con stock actual por debajo de su stock mínimo.
b. Descripción de aquellos productos con código compuesto por al menos tres dígitos pares.
c. Código de los dos productos más económicos.}

program ej5;
type
super = record
	codigo: integer;
	descripcion: string;
	stockA: integer;
	stockM: integer;
	precio: real;
end;
lista = ^nodo;
nodo = record
	dato: super;
	sig: lista;
end;


procedure leerRegistro (var s : super);
begin
	writeln('Ingrese codigo'); readln(s.codigo);
		if (s.codigo <> -1) then begin
			writeln('Ingrese descripcion'); readln(s.descripcion);
			writeln('Ingrese stock Actual'); readln(s.stockA);
			writeln('Ingrese stock Minimo'); readln(s.stockM);
			writeln('Ingrese stock Precio'); readln(s.precio);
		end
end;
procedure agregarAdelante (ss : super; var LL : lista);
var
nue : lista;
begin
new(nue);
LL^.dato:= ss;
LL^.sig:= LL;
LL:= nue;
end;
procedure crearNodo (var L : lista);
var
s: super;
begin
	leerRegistro(s);
	while (L^.dato.codigo <> -1) do begin
		agregarAdelante(s,L);
		leerRegistro(s);
	end;
end;


function porcentajes (x,t : integer): real;
var
res: real;
begin
res:= (x * 100) / t;
porcentajes:= res;
end;

function tieneTresPares(codigo: integer): boolean;
var
  dig, cant: integer;
begin
  cant := 0;
	while (codigo <> 0) and (cant < 3) do begin
		dig := codigo mod 10;
		if (dig mod 2 = 0) then
			cant := cant + 1;
			codigo := codigo div 10;
	end;
tieneTresPares := (cant >= 3);
end;

procedure recorrerLista (LL : lista);
var
pmin1, pmin2: real;
codmin1, codmin2, contStock, totalProductos: integer;
begin
pmin1:= 9999;
pmin2:= 9999;
contStock:= 0;
totalProductos:= 0;
codmin1:= 0;
codmin2:= 0;
	while (LL <> nil) do begin
	totalProductos:= totalProductos + 1;
		if (LL^.dato.precio < pmin1) then begin             // C
			pmin2:= pmin1;
			codmin2:= codmin1;
			pmin1:= LL^.dato.precio;
			codmin1:= LL^.dato.codigo;
		end
		else if (LL^.dato.precio < pmin2) then begin
				pmin2:= LL^.dato.precio;
				codmin2:= LL^.dato.codigo;
		end;
		
		if (LL^.dato.stockA < LL^.dato.stockM) then begin	//  A
			contStock:= contStock + 1;

		if (tieneTresPares(LL^.dato.codigo)) then           // B	
			writeln('El producto con codigo',LL^.dato.codigo, 'tiene 3 o + digitos pares');
		
		writeln('El porcentaje de productos con stock actual menor al minimo es de: ', porcentajes(contStock, totalProductos));
		writeln('El codigo del producto mas economico es: ',codmin1, 'y el codigo del segundo mas barato es: ',codmin2);
		LL:= LL^.sig;
	end;
end;
end;
// PP
var
lis: lista;
begin
lis:= nil;
crearNodo(lis);
end.

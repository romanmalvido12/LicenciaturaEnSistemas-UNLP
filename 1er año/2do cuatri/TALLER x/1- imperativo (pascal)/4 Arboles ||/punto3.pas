{a. Almacenar los productos vendidos en una estructura eficiente para la búsqueda por
código de producto. De cada producto deben quedar almacenados su código, la
cantidad total de unidades vendidas y el monto total. De cada venta se lee código de
venta, código del producto vendido, cantidad de unidades vendidas y precio unitario.
El ingreso de las ventas finaliza cuando se lee el código de venta -1.}

program pu3pr4;
type

producto = record
	codigo: integer;
	cantTotal: integer;
	montoTotal: real;
end;

venta = record
	codVenta: integer;
	codigo: integer;
	cantidadVendida: integer;
	precioUnitario: real;
end;

arbol1 = ^nodoA1;
nodoA1 = record
	dato: producto;
	HI: arbol1;
	HD: arbol1;
end;

procedure reasigno (var p: producto; v: venta);
begin
p.codigo:= v.codigo;
p.cantTotal:= v.cantidadVendida;
p.montoTotal:= (v.cantidadVendida * v.precioUnitario);
end;

procedure leo (var v: venta);
begin
readln(v.codVenta);
	if (v.codVenta <> -1) then begin
		readln(v.codigo);
		readln(v.cantidadVendida);
		readln(v.precioUnitario);
	end;
end;

procedure creoArbol (var a: arbol1; p: producto);
begin
	if (a = nil) then  begin
		new(a);
		a^.dato:= p;
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if (p.codigo = a^.dato.codigo) then begin
			a^.dato.cantTotal:= a^.dato.cantTotal + p.cantTotal;
			a^.dato.montoTotal:= a^.dato.montoTotal + p.montoTotal;
		end
		else begin
			if (a^.dato.codigo > p.codigo) then
				creoArbol(a^.HI,p)
			else
				creoArbol(a^.HD,p);
		end;	
	end;
end;

procedure generarArbol (var a: arbol1);
var
v: venta;
p: producto;
begin
leo(v);
reasigno(p,v);
	while (v.codVenta <> -1) do begin
		creoArbol(a,p);
		leo(v);
		reasigno(p,v);
	end;
end;

//Imprimir el contenido del árbol ordenado por código de producto.

procedure imprimirInOrder (a: arbol1);
begin
	if (a <> nil) then begin
		imprimirInOrder(a^.HI);
		writeln('El codigo de este arbol es: ', a^.dato.codigo);
		imprimirInOrder(a^.HD);
	end;
end;

// Retornar el código de producto con mayor cantidad de unidades vendidas.

procedure moduloC (a: arbol1; var max: integer; var cmax: integer);   // este modulo recorre todo el arbol y actualiza un codmax para el que tenga el montoTotalmax porque el arbol esta ordenado por otro criterio, 
// entonces no voy a buscar el maximo a la derecha del todo del arbol, debo recorrerlo entero. Sabemos que cuando hacemos un recorrido entero da igual si es pre, post o in order.
// Entonces como hay 2 datos que deberia devolver recursivamente NO puedo usar una funcion que retorna un solo dato
// Podria retornarme el codigo maximo pero no podria ir guardando el monto con el que gano para luego comparar o al reves, podria guardar el maximo pero no se quien seria
begin
	if (a <> nil) then begin
		moduloC(a^.HI,max,cmax);
		if (a^.dato.cantTotal > max) then begin
			max:= a^.dato.cantTotal;
			cmax:= a^.dato.codigo;
		end;
		moduloC(a^.HD,max,cmax);
	end;
end;



// Retornar el monto total entre todos los códigos de productos comprendidos entre dos valores recibidos (sin incluir) como parámetros.


function moduloD (a: arbol1; r1,r2: integer): real;
begin
	if (a = nil) then
		moduloD:= 0
	else begin
		if (a^.dato.codigo < r2) and (a^.dato.codigo > r1) then
			moduloD:= a^.dato.montoTotal + moduloD(a^.HD,r1,r2) + moduloD(a^.HI,r1,r2)
		else begin
			if (a^.dato.codigo <= r1) then
				moduloD:= moduloD(a^.HD,r1,r2)
			else
				moduloD:= moduloD(a^.HI,r1,r2);
		end;
	end;
end;

// PP
var
a1: arbol1;
cmax,max,r1,r2: integer;
mtotal: real;
BEGIN
a1:= nil;
generarArbol(a1);
imprimirInOrder(a1);
max:= -1;
cmax:= -1;
moduloC(a1,max,cmax);
writeln('El codigo del producto con mayor cantidad vendida es: ',cmax);
readln(r1);
readln(r2);
mtotal:= 0.0;
mtotal:= moduloD(a1,r1,r2);
writeln('El monto total de los cod con rango que ingresaste es de: ', mtotal);
END.







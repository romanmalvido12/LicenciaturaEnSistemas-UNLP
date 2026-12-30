{1. Un comercio desea generar una estructura con información de los productos vendidos a
partir de la información de ventas tiene en papel. Se pide:
a. Almacenar los productos vendidos en una estructura eficiente para la búsqueda por
código de producto. De cada producto deben quedar almacenados su código, la
cantidad total de unidades vendidas y el monto total. De cada venta se cargan código
de venta, código del producto vendido, cantidad de unidades vendidas y precio
unitario. El ingreso de las ventas finaliza cuando se lee el código de venta 0.
b. Imprimir el contenido del árbol ordenado por código de producto.
c. Retornar el menor código de producto.
d. Retornar la cantidad de códigos que existen en el árbol que son menores que un valor
que se recibe como parámetro.
e. Retornar el monto total entre todos los códigos de productos comprendidos entre dos
valores recibidos (sin incluir) como parámetros.}

program pu1pr4;
type

producto = record
	codigo: integer;
	cantidad: integer;
	montoTotal: real;
end;

venta = record
	codVenta: integer;
	codigoProd: integer;
	cantidad: integer;
	precioUnitario: real;
end;

arbol1 = ^nodoA1;
nodoA1 = record
	dato: producto;
	HI: arbol1;
	HD: arbol1;
end;

procedure leoVenta (var v: venta);
begin
read(v.codVenta);
	if (v.codVenta <> 0) then begin
		read(v.codigoProd);
		read(v.cantidad);
		read(v.precioUnitario);
	end;
end;

procedure reasigno (var p: producto; v: venta);
begin
p.codigo:= v.codigoProd;
p.cantidad:= v.cantidad; 
p.montoTotal:= (v.cantidad * v.precioUnitario);
end;

procedure creoA1 (var a: arbol1; p: producto);
begin
	if (a = nil) then begin
		new(a);
		a^.dato:= p;
		a^.HI:= nil;
		a^.HD:= nil;
	end
	
	else begin
	
		if (a^.dato.codigo = p.codigo) then begin // si el producto ya existe
			a^.dato.cantidad:= a^.dato.cantidad + p.cantidad;
			a^.dato.montoTotal:= a^.dato.montoTotal + p.montoTotal
		end
		else begin
		
			if (a^.dato.codigo < p.codigo) then
				creoA1(a^.HD,p)
			else 
				creoA1(a^.HI,p);
				
		end;
	end;
end;

procedure generoA1 (var a1: arbol1);
var
v: venta;
p: producto;
begin
leoVenta(v);
reasigno(p,v);
	while (v.codVenta <> 0) do begin
		creoA1(a1,p);
		leoVenta(v);
		reasigno(p,v);
	end;
end;

procedure imprimoA1 (a: arbol1);
begin
	if (a <> nil) then begin
		imprimoA1(a^.HI);
		writeln('El codigo de este producto es: ', a^.dato.codigo);
		imprimoA1(a^.HD);
	end;
end;

procedure retornarMenor (a: arbol1; var n: arbol1);
begin
	if (a <> nil) then begin
		if (a^.HI = nil) then
			n:= a
		else
			retornarMenor(a^.HI,n);
	end; 
end;

//Retornar la cantidad de códigos que existen en el árbol que son MENORES que un valor que se recibe como parámetro.

function moduloD (a: arbol1; v: integer): integer;   // si una funcion es recursiva debe retornar nada en el caso base, o nil, o un cero.
begin
	if (a = nil) then
		moduloD:= 0
	else begin
		if (v <= a^.dato.codigo) then  //si el codigo del nodo es mas grande del que ingresaron no debo contarlo asi que voy recursivamente hacia la izquierda, sin mirar la derecha.
			moduloD:= moduloD(a^.HI,v)
		else begin
			moduloD:= 1 + (moduloD(a^.HI,v)) + (moduloD(a^.HD,v)); // else estoy en un nodo que debo contar e ir hacia ambos lados en busqueda de numeros menores al valor ingresado, a la izquierda hay seguro, a la derecha puede que si, no es seguro.
		end;
	end;	
end;

// Retornar el MONTO TOTAL entre todos los códigos de productos comprendidos entre dos valores recibidos (sin incluir) como parámetros.

function moduloE (a: arbol1; r1,r2: integer): real;
begin
	if (a = nil) then
		moduloE:= 0
	else begin
		if ((a^.dato.codigo > r1) and (a^.dato.codigo < r2)) then   // si el nodo esta dentro del rango sumo y busco por izquierda y por derecha 
			moduloE:= (a^.dato.montoTotal) + moduloE(a^.HI,r1,r2) + moduloE(a^.HD,r1,r2)
		else begin													// si no esta en el rango voy para la derecha o para la izquierda, aprovechando el orden de la estructura
			if (a^.dato.codigo <= r1) then
				moduloE:= moduloE(a^.HD,r1,r2)
			else
				moduloE:= moduloE(a^.HI,r1,r2);
		end;
	end;
end;

// PP
var
a1: arbol1;
nodoMenor: arbol1;
cantMenores, valor, ra1, ra2: integer;
cantRango: real;
BEGIN
nodoMenor:= nil;
a1:= nil;
generoA1(a1);
imprimoA1(a1);
retornarMenor(a1,nodoMenor);
cantMenores:= 0;
readln(valor);
cantMenores:= moduloD(a1,valor);
writeln('La cantidad de nodos con codigo de producto menores al valor es de: ', cantMenores);
read(ra1); // rango 1 es el limite inferior del rango
read(ra2); //rango 2 es el limite superior del rango
cantRango:= 0.0;
cantRango:= moduloE(a1,ra1,ra2);
writeln('La cantidad de productos que tienen un codigo dentro de este rango de codigos es de: ', cantRango);
END.



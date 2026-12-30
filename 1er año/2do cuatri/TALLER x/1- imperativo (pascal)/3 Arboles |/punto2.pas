{Escribir un programa que:
a. Implemente un módulo que genere aleatoriamente información de ventas de un comercio.
Para cada venta generar código de producto, fecha y cantidad de unidades vendidas. Finalizar
con el código de producto 0. Un producto puede estar en más de una venta. Se pide:
i. Generar y retornar un árbol binario de búsqueda de ventas ordenado por código de
producto. Los códigos repetidos van a la derecha.
ii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por
código de producto. Cada nodo del árbol debe contener el código de producto y la
cantidad total de unidades vendidas.
iii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por
código de producto. Cada nodo del árbol debe contener el código de producto y la lista de
las ventas realizadas del producto.
Nota: El módulo debe retornar TRES árboles.}

program pr3punt2;
type

rango_dia = 0..31;

venta = record
	codigo: integer;
	dia: rango_dia;
	cantidad: integer;
end;

arbol1 = ^nodoA1;
nodoA1 = record
	dato: venta;
	HI: arbol1;
	HD: arbol1;
end;

producto = record
	codigo: integer;
	cantidadTotal: integer;
end;

arbol2 = ^nodoA2;
nodoA2 = record
	dato: producto;
	HI: arbol2;
	HD: arbol2;
end;

lista = ^nodo;
nodo = record
	dato: venta;
	sig: lista;
end;

datoA3 = record
	codigo: integer;
	l: lista; 
end;

arbol3 = ^nodoA3;
nodoA3 = record
	dato: datoA3;
	HI: arbol3;
	HD: arbol3;
end;

procedure agregarAdelante (var l: lista; v: venta);
var
nue: lista;
begin
new(nue);
nue^.dato:= v;
nue^.sig:= l;
l:= nue;
end;

procedure generarVenta (var v: venta);
begin
	v.codigo:= Random(9);  //codigo entre 0 y 15
	if (v.codigo <> 0) then begin
		v.dia:= Random(31) + 1;
		v.cantidad:= Random(100);
	end;
end;

procedure creoArbol (var a: arbol1; v: venta);
begin
	if (a = nil) then begin
		new(a);
		a^.dato:= v;
		a^.HI:= nil;
		a^.HD:= nil;
	end
else begin
	if (a^.dato.codigo > v.codigo) then
		creoArbol(a^.HI,v)
	else
		creoArbol(a^.HD,v);
end;

end;

procedure generarArbol (var a: arbol1);
var
v: venta;
begin
generarVenta(v);
	while (v.codigo <> 0) do begin
		creoArbol(a,v);
		generarVenta(v);
	end;
end;

procedure generarArbol2 (a1: arbol1; var a2: arbol2);   // new, hijos nil, datos a new;
begin
	if (a2 = nil) then begin
		new(a2);
		a2^.HI:= nil;
		a2^.HD:= nil;
		a2^.dato.codigo:= a1^.dato.codigo;
		a2^.dato.cantidadTotal:= a1^.dato.cantidad;
	end
	else begin
		if (a2^.dato.codigo = a1^.dato.codigo) then
			a2^.dato.cantidadTotal:= a2^.dato.cantidadTotal + a1^.dato.cantidad
		else begin
			if (a1^.dato.codigo < a2^.dato.codigo) then
				generarArbol2(a1,a2^.HI)
			else
				generarArbol2(a1,a2^.HD);
		end;	
	end;
end;

procedure recorroA1yGeneroA2 (a1: arbol1; var a2: arbol2);  // in order
begin
	if (a1 <> nil) then begin
		recorroA1yGeneroA2(a1^.HI,a2);
		generarArbol2(a1,a2);
		recorroA1yGeneroA2(a1^.HD,a2);
	end;
end;


procedure generarArbol3 (a1: arbol1; var a3: arbol3);
begin
	if (a3 = nil) then begin  // new, hijos nil, datos a new;
		new(a3);
		a3^.HI:= nil;
		a3^.HD:= nil;
		a3^.dato.codigo:= a1^.dato.codigo;
		a3^.dato.l:= nil;
		agregarAdelante(a3^.dato.l,a1^.dato);
	end
	else begin
		if (a3^.dato.codigo = a1^.dato.codigo) then
			agregarAdelante(a3^.dato.l,a1^.dato)
		else begin
			if (a1^.dato.codigo < a3^.dato.codigo) then
				generarArbol3(a1,a3^.HI)
			else
				generarArbol3(a1,a3^.HD);
		end;	
	end;
end;

procedure recorroA1yGeneroA3 (a1: arbol1; var a3: arbol3);
begin
	if (a1 <> nil) then begin
		recorroA1yGeneroA3(a1^.HI,a3);
		generarArbol3(a1,a3);
		recorroA1yGeneroA3(a1^.HD,a3);
	end;
end;

procedure armarLos3Arboles (var a1: arbol1; var a2: arbol2; var a3: arbol3);
begin
generarArbol(a1);
recorroA1yGeneroA2(a1,a2);
recorroA1yGeneroA3(a1,a3);
end;

{ Módulo recursivo que hace el trabajo pesado }
procedure dibujarArbol (a: arbol1; espacio: integer);
var
	i: integer;
begin
	if (a <> nil) then begin
		{ 1. Aumentamos el espacio para el nivel actual (5 espacios por nivel) }
		espacio := espacio + 5;
		
		{ 2. Vamos todo a la DERECHA primero (para que quede arriba en la pantalla) }
		dibujarArbol(a^.HD, espacio);
		
		{ 3. Imprimimos los espacios en blanco para hacer la "sangría" }
		for i := 1 to (espacio - 5) do
			Write(' ');
			
		{ 4. Imprimimos el CÓDIGO del nodo actual }
		WriteLn(a^.dato.codigo);
		
		{ 5. Vamos a la IZQUIERDA (para que quede abajo en la pantalla) }
		dibujarArbol(a^.HI, espacio);
	end;
end;

{ Módulo "Fachada" para llamarlo fácil desde el PP sin mandarle el 0 }
procedure imprimirArbolVisual (a: arbol1);
begin
	WriteLn('-------------------------------------------------------');
	WriteLn('               ARBOL BINARIO DE VENTAS                 ');
	WriteLn('-------------------------------------------------------');
	if (a = nil) then
		WriteLn('El arbol esta vacio.')
	else
		dibujarArbol(a, 0); // Arrancamos con 0 espacios
	WriteLn('-------------------------------------------------------');
end;


// PP
var
a1: arbol1;
a2: arbol2;
a3: arbol3;
begin
randomize;
a1:= nil;
a2:= nil;
a3:= nil;
armarLos3Arboles(a1,a2,a3);
imprimirArbolVisual(a1);
end.









{2. Escribir un programa que:
a. Implemente un módulo que genere aleatoriamente información de ventas de un comercio. Para cada venta generar código de producto, fecha y cantidad de 
unidades vendidas. Finalizar con el código de producto 0. Un producto puede estar en más de una venta. 
  Se pide: 
  i. Generar y retornar un árbol binario de búsqueda de ventas ordenado por código de producto. Los códigos repetidos van a la derecha. 
  ii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por código de producto. (arbol_2) Pero contiene cada nodo del árbol
   el código de producto y la cantidad total de unidades vendidas.  



  iii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por código de producto. Cada nodo del árbol debe contener
    el código de producto y la lista de las ventas realizadas del producto. 
b. Implemente un módulo que reciba el árbol generado en i. y una fecha y retorne la cantidad total de productos vendidos en la fecha recibida. 
c. Implemente un módulo que reciba el árbol generado en ii. y retorne el código de producto con mayor cantidad total de unidades vendidas. 
d. Implemente un módulo que reciba el árbol generado en iii. y retorne el 
código de producto con mayor cantidad de ventas.}


program practica3ejercicio2;
type
rangoCodigo = 0..5000;
rangoDia = 1..31;
rangoUnidades = 1..40;

ventas = record
	codProducto: rangoCodigo;
	dia: rangoDia;
	unidades: rangoUnidades;
end;

arbol = ^nodo;
nodo = record
	dato: ventas;
	HI: arbol;
	HD: arbol;
end;

procedure insertarArbol (var A : arbol; V : ventas);  //el puntero a la raiz no se pierde por la recursividad, la ultima ejecucuion que se termina de cerrar es la primera y alli A es la raiz
begin
	if (A = nil) then begin
		new(A);
		A^.dato:= V;
		A^.HI:= nil;
		A^.HD:= nil;
		end
	else begin
		if (V.codProducto < A^.dato.codProducto) then
			insertarArbol(A^.HI,V)
		 else
			insertarArbol(A^.HD,V);
	end;
end;

procedure generarVenta (var v : ventas);
begin
v.codProducto:= Random (5001);  //codigo entre 0 y 5000 inclusive ambos
v.dia:= Random(31) + 1;
v.unidades:= Random(40) + 1;
end;

procedure generarArbol (var A : arbol);
var
venta: ventas;
begin
A:= nil;
generarVenta(venta);
	while (venta.codProducto <> 0) do begin
		insertarArbol(A,venta);
		generarVenta(venta);
	end;
end;



/////////////////////////////////////////////////////////////////////
// ii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por código de producto. (arbol_2) Pero contiene cada nodo del árbol
// el código de producto y la cantidad total de unidades vendidas.
arbol2 = ^nodo2
nodo2 = record
	dato: productosVendidos;
	HI: arbol2;
	HD: arbol2;
end;

productosVendidos = record
	codProducto: rangoCodigo;
	unidades: rangoUnidades;
end;

procedure generarArbol2 (var A2 : arbol; A : arbol);
var
productos: productosVendidos;
begin
	if (A2 = nil) then begin
		new(A2);
		A2^.dato.codProducto:= A^.dato.codProducto;
		A2^.dato.unidades:= A^.dato.unidades;
		A2^.HI:= nil;
		A2^.HD:= nil;
	end;
end;

// PP
var
a: arbol;
a2: arbol2;
begin
Randomize;
generarArbol(a);
generarArbol2(a2,a);
end.

{El supermercado Consumo necesita un sistema para procesar la información de sus ventas.
 De cada venta se conoce: código de cliente, código de sucursal (1 a 10), número de factura y monto.
a) Implementar un módulo que lea información de las ventas (la lectura finaliza al ingresar código de cliente 0).
Generar:
i. Una estructura de datos eficiente para la búsqueda por DNI de cliente.
 Para cada DNI debe almacenarse una lista con todas sus compras (código de sucursal, número de factura y monto).
ii. Un vector que almacene la cantidad de ventas realizadas en cada sucursal.
b) Realizar un módulo que reciba la estructura generada en el inciso a.i, un monto y un DNI.
 El módulo debe retornar *verdadero* si existe una factura cuyo monto sea igual al monto ingresado para el DNI ingresado.
c) Realizar un módulo recursivo que reciba la estructura generada en el inciso a.ii y un valor entero y retorne si
 existe o no una sucursal con cantidad de ventas igual al valor recibido.}
 program supermercado;
 const 	
	dimF = 10;
type
	 rangoSucursal = 1..dimF;
	 
	 venta = record
		 dni : integer;
		 codigoSucursal : rangoSucursal;
		 numFactura: integer;
		 monto : real;
	end;
	
	registroLista = record
		codigoSucursal : rangoSucursal;
		 numFactura: integer;
		 monto : real;
	end;
	listaCompras = ^nodoLista;
		 nodoLista = record
			dato: registroLista;
			sig: listaCompras;
	    end;
	 registroArbol = record
			dni:integer;
			lista:listaCompras;
	 end;
	 
	 arbol = ^nodo;
		 nodo = record
			dato : registroArbol;
			hd:arbol;
			hi:arbol;
	     end;
	  
	  vectorSucursales = array [rangoSucursal] of integer; // vector contador de sucursales. i = codsucursal
{a) Implementar un módulo que lea información de las ventas (la lectura finaliza al ingresar código de cliente 0).
Generar:}
procedure leerVenta ( var dato:venta );
begin
	 dato.dni := random(100);
	 if(dato.dni <> 0 ) then begin
		 dato.codigoSucursal := random(10)+1;
		 dato.numFactura := random(100)+1;
		 dato.monto := random(1000)+1;
	 end;
end;
{i. Una estructura de datos eficiente para la búsqueda por DNI de cliente.
 Para cada DNI debe almacenarse una lista con todas sus compras (código de sucursal, número de factura y monto).}
 procedure agregarAdelante(var l:listaCompras; dato: venta);
 var
	nue:listaCompras;
begin
	 new(nue);
	 nue^.dato.codigoSucursal := dato.codigoSucursal;
	 nue^.dato.numFactura := dato.numFactura;
	 nue^.dato.monto := dato.monto;
	 nue^.sig := l;
	 l:= nue;
end;
procedure insertarArbol(var a:arbol; dato: venta);
begin
	 if( a = nil ) then begin
		 new(a);
		 a^.dato.dni := dato.dni;
		 a^.dato.lista := nil;
		 agregarAdelante(a^.dato.lista,dato);
		 a^.hd := nil;
		 a^.hi := nil;
	 end
	 else if(a^.dato.dni > dato.dni ) then
		  insertarArbol(a^.hi,dato)
	 else if (a^.dato.dni < dato.dni ) then
		 insertarArbol(a^.hd,dato)
	 else
		 agregarAdelante(a^.dato.lista,dato); // lei el mismo dni, agrego a la lista
end;
{ii. Un vector que almacene la cantidad de ventas realizadas en cada sucursal.}
procedure generarEstructuras(var a:arbol; var v:vectorSucursales);
var
	 dato:venta;
begin
	 leerVenta(dato);
	 while(dato.dni <> 0) do begin
		 insertarArbol(a,dato);
		 v[dato.codigoSucursal] := v[dato.codigoSucursal] + 1;
		 leerVenta(dato);
	 end;
end;
{b) Realizar un módulo que reciba la estructura generada en el inciso a.i, un monto y un DNI.
 El módulo debe retornar *verdadero* si existe una factura cuyo monto sea igual al monto ingresado para el DNI ingresado.}
 function existeDni(a:arbol;dni:integer) : listaCompras; //devuelve el NODO si encuentra
 begin
	 if ( a = nil ) then
		existeDni:= nil // esta vacia
    else if(dni = a^.dato.dni) then
		 existeDni := a^.dato.lista // devuelvo el NODO
	else if (dni < a^.dato.dni) then
		 existeDni := existeDni(a^.hi,dni)
	 else
		 existeDni := existeDni(a^.hd,dni);
 end;
 
 function montoMax(l:listaCompras; monto:real): boolean; //cuenta en el nodo cuantos montos hay q superen el valorq recibe
 begin
	 if(l = nil ) then 
		 montoMax := false // lista vacia o final no hay nada q comparar
	 else if(monto = l^.dato.monto) then
		  montoMax := true
	 else
		 montoMax := montoMax(l^.sig,monto);
 end;
 function buscar(a:arbol;monto:real;dni:integer):boolean;
 var
	l:listaCompras;
begin
	 l := existeDni(a,dni);
	 if(l = nil) then
		 buscar := false
	else
		buscar := montoMax(l,monto);
end;
 
 {c) Realizar un módulo recursivo que reciba la estructura generada en el inciso a.ii y un valor entero y retorne si
 existe o no una sucursal con cantidad de ventas igual al valor recibido.}
 function existeCantidad(v:vectorSucursales; dimL,valor,i:integer): boolean;
 begin
	 if( i >dimL) then
		existeCantidad := false
	else if(v[i] = valor ) then
		 existeCantidad := true
	else
		existeCantidad := existeCantidad(v,dimL,valor,i+1);
 end;
 {adicionales para el pp}
 procedure inicializarVector(var v:vectorSucursales);
var
	i:integer;
begin
	 for i := 1 to dimF do
		 v[i] := 0;
end;
procedure imprimirLista(l:listaCompras);
begin
	 if ( l <> nil ) then begin
		 writeln('|Codigo de sucursal : ', l^.dato.codigoSucursal,
					   '| Numero de factura: ', l^.dato.numFactura,
					   '| Monto de la factura: ', l^.dato.monto:0:2);
		 imprimirLista(l^.sig);
	 end;
end;
procedure imprimirArbol(a:arbol);
begin
	 if(a <> nil ) then begin
		 imprimirArbol(a^.hi);
		 writeln('DNI: ', a^.dato.dni);
		 imprimirLista(a^.dato.lista);
		 imprimirArbol(a^.hd);
	 end;
end;
procedure imprimirVector(v: vectorSucursales);
var
  i: integer;
begin
  for i := 1 to dimF do
    writeln('Sucursal ', i, ' -> ', v[i], ' ventas.');
end;
{b) Realizar un módulo que reciba la estructura generada en el inciso a.i, un monto y un DNI.
 El módulo debe retornar *verdadero* si existe una factura cuyo monto sea igual al monto ingresado para el DNI ingresado.
c) Realizar un módulo recursivo que reciba la estructura generada en el inciso a.ii y un valor entero y retorne si
 existe o no una sucursal con cantidad de ventas igual al valor recibido.}
var
	a:arbol;
	v:vectorSucursales;
	dni,valor:integer; 
	monto:real;
begin
	a := nil;
	inicializarVector(v);
	generarEstructuras(a,v);
	writeln('');
	writeln('ARBOL :');
	imprimirArbol(a);
	writeln('');
	writeln('Ingrese un dni y un monto :');
	readln(dni); readln(monto);
	writeln('El monto: ', monto:0:2 ,' coincide con alguna factura?: ', buscar(a,monto,dni));
	writeln('');
	writeln('VECTOR DE VENTAS');
	imprimirVector(v);
	writeln('Ingrese una cantidad de ventas: '); readln(valor);
	if(existeCantidad(v,10,valor,1)) then
		 writeln('Existe una sucursal con: ', valor ,' ventas. ')
	else
		writeln('No existe una sucursal con la cantidad de ventas ingresado.');
end.

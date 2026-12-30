program parcialRacing;
type
compra = record
	factura: integer;
	monto: real;
end;

lista = ^nodoLista;
nodoLista = record
	dato: compra;
	sig: lista;
end;

venta = record
	dni: integer;
	sucursal: integer;
	factura: integer;
	monto: real;
end;

datoA = record
	dni: integer;
	L: lista;
end;

arbol = ^nodoArbol;
nodoArbol = record
	dato: datoA;
	HI: arbol;
	HD: arbol;
end;

vector = array [1..10] of integer;

procedure inicializarVector (var v: vector);
var
i: integer;
begin
	for i:= 1 to 10 do begin
		v[i]:= 0;
	end;
end;

procedure agregarAdelante(var L: Lista; c: compra);
var
aux: lista;
begin
	 new(aux);
	 aux^.dato.factura:= c.factura;
	 aux^.dato.monto:= c.monto;
	 aux^.sig:= L;
	 L:= aux;
end;

procedure crearArbol (var a: arbol; v: venta);
var
c: compra;
begin
c.factura:= v.factura;
c.monto:= v.monto;
	if (a = nil) then begin
		new(a);
		a^.dato.dni:= v.dni;
		a^.dato.L:= nil;
		agregarAdelante(a^.dato.L,c);
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else if (a^.dato.dni = v.dni) then
			agregarAdelante(a^.dato.L,c)
		else if (a^.dato.dni > v.dni) then
			crearArbol(a^.HI,v)
			else 
			crearArbol(a^.HD,v);
end;

procedure leerVenta (var v: venta);
begin
write('Ingrese DNI: '); readln(v.dni);
	if (v.dni <> 0) then begin
		write('Ingrese factura: '); readln(v.factura);
		write('Ingrese monto: '); readln(v.monto);
		write('Ingrese sucursal: '); readln(v.sucursal);
	end;
end;

procedure ModuloA (var a: arbol; var vec: vector);
var
v: venta;
begin
leerVenta(v);
	while (v.dni <> 0) do begin
		vec[v.sucursal]:= vec[v.sucursal] + 1;
		crearArbol(a,v);
		leerVenta(v);
	end;
end; 

procedure recorroLista (L: lista; unMonto: real; var cant: integer);
begin
cant:= 0;
	while (L <> nil) do begin
		if (L^.dato.monto < unMonto) then
			cant:= cant + 1;
		L:= L^.sig;
	end;
end;

function buscarNodo (a: arbol; dni: integer): arbol;
begin
	if (a = nil) then 
		buscarNodo:= nil
	else if (a^.dato.dni = dni) then
		buscarNodo:= a
	else if (a^.dato.dni < dni) then
		buscarNodo:= buscarNodo(a^.HD,dni)
		else 
			buscarNodo:= buscarNodo(a^.HI,dni);
end;

procedure moduloB (a: arbol; unMonto: real; unDni: integer; var cant: integer);
var
aa: arbol;
begin
aa:= buscarNodo(a, unDni);
	if (aa <> nil) then begin
		recorroLista(aa^.dato.L,unMonto,cant);
		writeln('Modulo B: veces = ', cant);
	end
	else 
		writeln('No se encontro el nodo con ese DNI');
end;

function moduloC (v: vector; x: integer; i: integer): boolean;
begin
	if (i >= 11) then
		moduloC:= false
	else if (v[i] = x) then
		moduloC:= true
	else 
		moduloC:= moduloC(v,x,i+1);
end;

// PP


var
a: arbol;
v: vector;
unDni,cant,x,i: integer;
unMonto: real;
begin
i:= 1;
a:= nil;
cant:= 0;
inicializarVector(v);
ModuloA(a,v);
writeln('Ingrese un monto y dni: '); readln(unMonto);readln(unDni);
moduloB(a,unMonto,unDni,cant);
readln(x);
writeln(moduloC(v,x,i));
end.

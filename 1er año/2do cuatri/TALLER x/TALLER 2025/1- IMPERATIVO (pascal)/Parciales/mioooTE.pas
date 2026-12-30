program turnoE;
type

rangoCodSucursal = 1..10;

ventas = record
	dni: integer;
	codSucursal: rangoCodSucursal;
	factura: integer;
	monto: real;
end;



lista = ^nodoL;

datoArbol = record
	dni: integer;
	L: lista;
end;

datoLista = record
	factura: integer;
	monto: real;
end;


arbol = ^nodo;
nodo = record
	dato: datoArbol;
	HI: arbol;
	HD: arbol;
end;


nodoL = record
	dato: datoLista;
	sig: lista;
end;

procedure agregarAdelante(var L: Lista; v : ventas);
var
aux: Lista;
begin
	 new(aux);
	 aux^.dato.factura:= v.factura;
	 aux^.dato.monto:= v.monto;
	 aux^.sig:= L;
	 L:= aux;
end;

procedure insertar (var a: arbol; v: ventas);  
begin
	if (a = nil) then begin 						//si el nodo esta vacio encontre el lugar (y el dni no estaba antes creado como nodo del arbol)
		new(a);										//reservo memoria y engancho
		a^.dato.dni:= v.dni;						//dni al nuevo nodo
		a^.dato.L:= nil;							//inicializo la lista de este nuevo dni
		agregarAdelante(a^.dato.L,v);				//y agrego el registro a la lista
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		 if(a^.dato.dni = v.dni) then 				//dni = dni: compra del mismo tipo, añado a la lista del nodo actual
			agregarAdelante(a^.dato.L,v)
		 else begin
			if(v.dni < a^.dato.dni) then			//si no, si es menor llamo recursivo con HI
				insertar(a^.HI,v)
			else
				insertar(a^.HD,v);					//si no, (es mayor)  llamo recursivo con HD
			end;
		 end;
end;

procedure leerVentas (var v: ventas);
begin
readln(v.dni);
	if (v.dni <> 0) then begin
		readln(v.codSucursal);
		readln(v.Factura);
		readln(v.monto);
	end;
end;

procedure cargarArbol (var a: arbol);
var
v: ventas;
begin
leerVentas(v);
	while (v.dni <> 0) do begin
		insertar(a,v);
		leerVentas(v);
	end;
end;

// PP
var
a: arbol;
begin
cargarArbol(a);
end.

program fhiojfsijh;

type

arbol = ^nodoA;
 
Lista = ^nodoL;

venta = record
	 dni: integer;
	 codigo: integer;
	 factura: integer;
	 monto: real;
	end;

datoArbol = record
	 dni: integer;
	 L: Lista;
	end;
	
datoLista = record
	 factura: integer;
	 monto: real;
	end;

nodoA = record
	dato: datoArbol;
	HI: arbol;
	HD: arbol;
	end;
	
nodoL = record
	 dato: DatoLista;
	 sig: Lista;
	end;
	
vector = array[1..10] of integer;

procedure inicializarVector(var v: vector);
var
i: integer;
begin
	 for i:= 1 to 10 do
		v[i]:= 0;
end;

procedure leerVenta(var v: venta);
begin
	 v.dni := random(25);
	 if(v.dni <> 0) then begin
		 v.monto:= random((1000)+999)/2;
		 v.codigo:= random(10)+1;
		 v.factura:= random(100)+1;
		end;
end;

procedure agregarAdelante(var L: Lista;v:venta);
var
aux: Lista;
begin
	 new(aux);
	 aux^.dato.factura:= v.factura;
	 aux^.dato.monto:= v.monto;
	 aux^.sig:= L;
	 L:= aux;
end;
procedure ArmarArbol(var a : arbol; v: venta);
begin
	 if(a = nil) then begin
		 new(a);
		 a^.dato.dni:= v.dni;
		 a^.dato.L:= nil;
		 agregarAdelante(a^.dato.L,v);
		 a^.HI:= nil;
		 a^.HD:= nil;
		end
		else begin
		 if(a^.dato.dni = v.dni) then 
			agregarAdelante(a^.dato.L,v)
		 else if(v.dni < a^.dato.dni) then
		 armarArbol(a^.HI,v)
		 else
		 armarArbol(a^.HD,v);
		end;
end;

procedure ModuloA(var a: arbol; var v: vector);
var
vent: venta;
begin
	 a:= nil;
	 inicializarVector(v);
	 leerVenta(vent);
	 while(vent.dni <> 0) do begin
		 armarArbol(a,vent);
		 v[vent.codigo]:= v[vent.codigo] + 1;
		 leerVenta(vent);
		end;
end;

function ContarLista(L: Lista; monto: real): integer;
begin
	 ContarLista:= 0;
	 while(L <> nil) do begin
		 if(L^.dato.monto > monto) then
			ContarLista:= ContarLista + 1;
		 L:= L^.sig;
		end;
end;

function Buscar(a: arbol; dni: integer; monto: real): integer;
begin
	 if(a = nil) then
	 Buscar:= -1
	 else
	 if(a^.dato.dni = dni) then
	 Buscar:= ContarLista(a^.dato.L,monto)
	 else
	 if(dni < a^.dato.dni) then
	 Buscar:= Buscar(a^.HI,dni,monto)
	 else
	 Buscar:= Buscar(a^.HD,dni,monto);
end;

procedure ModuloB(a: arbol);
var
monto: real;
dni,cant: integer;
begin
	 writeln('ingrese el dni a evaluar');
	 readln(dni);
	 writeln('ingrese el monto a evaluar');
	 readln(monto);
	 cant:= Buscar(a,dni,monto);
	 if(cant = - 1) then
		writeln('el dni ingresado no esta en el arbol')
		else
		writeln('la cantidad de facturas cuyo monto supera ',monto,' del dni ',dni,' es de: ',cant);
end;

procedure Maximorecursivo(v: vector; pos: integer;var cantMax,codMax: integer);
begin
	 if(pos <= 10) then begin
		 if(v[pos] > cantMax) then begin
			 cantMax:= v[pos];
			 codMax:= pos;
			end;
		 Maximorecursivo(v,pos+1,cantMax,codMax);
		end;
end;

procedure ModuloC(v: vector);
var
pos,cantMax,codMax: integer;
begin
	 pos:= 1;
	 cantMax:= -1;
	 codMax:= 0;
	 Maximorecursivo(v,pos,cantMax,codMax);
	 writeln('el codigo de sucursal con mayor cantidad de ventas es: ',codMax,' con ',cantMax);
end;

procedure leerLista(L: Lista);
begin
	 while(L <> nil) do begin
		 writeln('factura: ',L^.dato.factura);
		 writeln('monto: ',L^.dato.monto:2:2);
		 writeln('------------------------------');
		 L:= L^.sig;
		end;
end;

procedure leerArbol(a: arbol);
begin
	 if(a <> nil) then begin
		 leerArbol(a^.HI);
		 writeln('dni: ',a^.dato.dni);
		 leerLista(a^.dato.L);
		 writeln('-----------------------');
		 leerArbol(a^.HD);
		end;
end;

var
a: arbol;
v: vector;
begin
	 randomize;
	 ModuloA(a,v);
	 leerArbol(a);
	 ModuloB(a);
	 ModuloC(v);
end.

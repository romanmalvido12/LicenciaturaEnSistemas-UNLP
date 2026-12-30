program final_4;
type

rango_razon = 1..3;

empleado = record
	dni: integer;
	codigo: integer;
	nro: byte;
end;

datoL = record
	dni: integer;
	codigo: integer;
	nro: byte;
	razon: rango_razon;
end;

lista = ^nodo;
nodo = record
	dato: datoL;
	sig: lista;
end;

procedure leo (var e: empleado);
begin
read(e.dni);
	if (e.dni <> 0) then begin
		read(e.codigo);
		read(e.nro);
	end;
end;

function noDivisible (x: integer; nro: integer): boolean;
begin
noDivisible:= ((x mod nro) <> 0);
end;

procedure agregarAdelante (var l: lista; e: empleado; razon: integer);
var
nue: lista;
aux: datoL;
begin
new(nue);
aux.dni:= e.dni;
aux.codigo:= e.codigo;
aux.nro:= e.nro;
aux.razon:= razon;
nue^.dato:= aux;
nue^.sig:= l;
l:= nue;
end;

function nocumpleetapa2 (dni: integer; cod: integer): boolean;
var
aux,ult,suma1,suma2: integer;
begin
aux:= dni;
ult:= aux mod 10;
	while (aux > 9) do begin
		aux:= aux div 10;
	end;
suma1:= ult + aux;

aux:= cod;
ult:= aux mod 10;
	while (aux > 9) do begin
		aux:= aux div 10;
	end;
suma2:= ult + aux;

nocumpleetapa2:= (suma1 <> suma2);
end;

procedure leer (var l: lista);
var
e: empleado;
r: integer;
begin
leo(e);
	while (e.dni <> 0) do begin
		if (noDivisible(e.dni,e.nro)) then begin
			r:= 1;
			agregarAdelante(l,e,r)
		end
		else if (nocumpleetapa2(e.dni,e.codigo)) then begin
				r:= 2;
				agregarAdelante(l,e,r);
		end
		else if (noDivisible(e.codigo,e.nro)) then begin
				r:= 3;
				agregarAdelante(l,e,r);
			 end;
		leo(e);
	end;
end;

// PP
var
l: lista;
BEGIN
l:= nil;
leer(l);
END.


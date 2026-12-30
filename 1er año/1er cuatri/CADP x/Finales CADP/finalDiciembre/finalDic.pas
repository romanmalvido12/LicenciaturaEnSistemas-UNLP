program final_4;
type

top10 = record
	anio: integer;
	cantidad: integer;
	montoTotal: real;
end;

vectorC = array[1..10]of top10;

empleado = record
	nombre: string;
	anio: integer;
	salario: real;
end;

lista = ^nodo;
nodo = record
	dato: empleado;
	sig: lista;
end;

procedure cargarLista (var l: lista); // se dispone
begin
end;

procedure inicializarV (var v: vectorC);
var
i: integer;
begin
	for i:= 1 to 10 do begin
		v[i].anio:= -1;
		v[i].cantidad:= 0;
	end;
end;

procedure actualizarMax (var v: vectorC; cantAct: integer; anioAct: integer; monto: real);
var
i,posmin,min: integer;
begin
posmin:= -1;
min:= 9999;
	for i:= 1 to 10 do begin      			   // busco el minimo en el vector (no queda ordenado pero la consigna no lo pide tampoco)
		if (v[i].cantidad < min) then begin
			posmin:= i;
			min:= v[i].cantidad;
		end;
	end;
	
	if (cantAct > v[posmin].cantidad) then begin  // si mi numero es mayor al minimo del vector lo cambio, sino no esta en el top.
		v[posmin].cantidad:= cantAct;
		v[posmin].anio:= anioAct;
		v[posmin].montoTotal:= monto;
	end;
end;

procedure imprimirV (v: vectorC);
var
i: integer;
begin
	for i:= 1 to 10 do begin
		writeln('Uno de los 10 anios con mas gente es: ', v[i].anio, ' con esta cantidad de gente: ', v[i].cantidad);
		writeln('El monto total de este anio es de: ', v[i].montoTotal);
	end;
end;

procedure recorrerLista (l: lista; var vC: vectorC);
var
act,cont: integer;
monto: real;
begin

	while (l <> nil) do begin
		act:= l^.dato.anio;
		cont:= 0;
		monto:= 0.0;
		while (l <> nil) and (l^.dato.anio = act) do begin
			cont:= cont + 1;
			monto:= monto + l^.dato.salario;
			l:= l^.sig;
		end;
		actualizarMax(vC,cont,act,monto);
	end;
end;

// PP
var
l: lista;
vC: vectorC;
BEGIN
l:= nil;
cargarLista(l); // se dispone
inicializarV(vC);
recorrerLista(l,vC);
imprimirV(vC);
END.


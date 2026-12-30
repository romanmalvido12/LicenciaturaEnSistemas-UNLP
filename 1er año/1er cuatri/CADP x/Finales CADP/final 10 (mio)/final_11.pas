program final_11;
type

datoV = record
	anio: integer;
	totalEmpleados: integer;
end;

vector = array[1..10] of datoV;

empleados = record
	nombre: string;
	anio: integer;
	salario: real;
end;

procedure cargarLista (var l: lista);
begin
end;

lista ^nodo;
nodo = record
	dato: empleados;
	sig: lista;
end;

procedure minimoYreemplazo (v: vector; total: integer);
var
i,min,pos: integer;
begin
min:= v[1];
pos:= 1;
	for i:= 2 to 10 do begin  // busco el minimo
		if (v[i] < min) then
			min:= v[i];
			pos:= i;
	end;

	if (min < total) then begin  // si lo leido es mas grande que el minimo del vector actualizo
		v[pos]:= total;
	end;
	
end;

procedure recorrer (l: lista);
var
actual,cont: integer;
begin

	while (l<> nil)do begin
		
		actual:= l^.dato.anio;
		while (l <> nil) and (l^.dato.anio = actual) do begin
			
			
			l:= l^.sig;
		end;
	end;

end;

// PP
var
l: lista;
begin
cargarLista(l);
recorrer(l);
end.

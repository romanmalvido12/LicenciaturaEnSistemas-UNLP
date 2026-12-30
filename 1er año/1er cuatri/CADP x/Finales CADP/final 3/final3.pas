program final_3;
type

rango_categoria = 1..5;

vectorC = array[1..5]of integer;

participante = record
	dni: integer;
	nombre: string;
	categoria: rango_categoria;
	fecha: string;
end;

vector = array[1..5000]of participante;

lista = ^nodo;
nodo = record
	dato: participante;
	sig: lista;
end;

procedure inicializarV (var vC: vectorC);
var
i: integer;
begin
	for i:= 1 to 5 do
		vC[i]:= 0;
end;

procedure agregarAdelante (var l: lista; d: participante);
var
nue: lista;
begin
new(nue);
nue^.dato:= d;
nue^.sig:= l;
l:= nue;
end;

procedure cargarVector (var v: vector; dimL: integer);  // se dispone
begin
end;
	
procedure recorrerVector (v: vector; var l: lista; dL: integer; vC: vectorC);
var
i: integer;
begin
	for i:= 1 to dL do begin
		vC[v[i].categoria]:= vC[v[i].categoria] + 1;
	end;
	
	for i:= 1 to dL do begin
		if (vC[v[i].categoria] <= 50) then
			agregarAdelante(l,v[i]);
	end;
	
end;	

// PP
var
v: vector;
vC: vectorC;
dimL: integer;
l: lista;
BEGIN
cargarVector(v,dimL);  //se dispone
l:= nil;
inicializarV(vC);
recorrerVector(v,l,dimL,vC);
END.


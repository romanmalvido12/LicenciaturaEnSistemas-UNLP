{3.- Implementar un programa que invoque a los siguientes módulos.
a. Un módulo recursivo que retorne un vector de 20 números enteros “random” mayores a 300 y menores a 1550 (incluidos ambos).
b. Un módulo que reciba el vector generado en a) y lo retorne ordenado. (Utilizar lo realizado en la práctica anterior)


c. Un módulo que realice una búsqueda dicotómica en el vector, utilizando el siguiente encabezado:
Procedure busquedaDicotomica (v: vector; ini,fin: indice; dato:integer; var pos: indice);
Nota: El parámetro “pos” debe retornar la posición del dato o -1 si el dato no se encuentra en el vector.
Desafío…}

program practica2ejercicio3;
const
dimF = 20;
type
vector = array[1..dimF] of integer;

procedure cargarVector (var V : vector; var dL: integer);
begin
	if (dL <= dimF) then begin 			//como no es una funcion en la que, si llego al caso base devuelvo algo, tengo que tomar 
										//el if que entre en todos los casos menos el base
		dL:= dL + 1;
		v[dL]:= 300 + random(1551-300);
		cargarVector(V,dL);
		end;
end;

procedure imprimirVector (v:vector);
var
i: integer;
begin
	for i:= 1 to dimF do begin
		writeln('El numero random de la posicion: ',i,' es: ',v[i]);
	end;
end;

procedure seleccion (var v:vector; dL:integer);
var
i,j,pos,item: integer;
begin
	for i:= 1 to (dL - 1) do begin
		pos:= i;
		for j:= i+1 to dL do
			if (v[j] < v[pos]) then
				pos:= j;

	item:= v[pos];
	v[pos]:= v[i];
	v[i]:= item;
	end;
end;

{c. Un módulo que realice una búsqueda dicotómica en el vector, utilizando el siguiente encabezado:
Procedure busquedaDicotomica (v: vector; ini,fin: indice; dato:integer; var pos: indice);
Nota: El parámetro “pos” debe retornar la posición del dato o -1 si el dato no se encuentra en el vector.}

// PP
var
v: vector;
dimL: integer;
begin
Randomize;
dimL:= 0;
cargarVector(v,dimL);
imprimirVector(v);
seleccion(v,dimL);
imprimirVector(v);
//busquedaDicotomica();
end.

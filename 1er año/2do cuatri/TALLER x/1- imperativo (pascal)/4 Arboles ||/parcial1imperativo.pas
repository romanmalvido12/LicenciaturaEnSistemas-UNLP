


{			falta el C que es de ORDENACION DE VECTORES 			}


program parcial1imperativo;
type

// el código del material base y la cantidad de artesanías del material

rango_material = 0..8;

datoV = record
	material: integer;
	cantidad: integer;
end;

vector = array[rango_material] of datoV;

artesania = record
	numero: integer;
	dni: integer;
	material: rango_material;
end;

datoA1 = record
	dni: integer;
	contador: integer;
end;

arbol1 = ^nodoA1;
nodoA1 = record
	dato: datoA1;
	HI: arbol1;
	HD: arbol1;
end;

procedure creoA1 (var a: arbol1; dni: integer);
begin
	if (a = nil) then begin
		new(a);
		a^.dato.dni:= dni;
		a^.dato.contador:= 1;
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if (a^.dato.dni = dni) then begin
			a^.dato.contador:= a^.dato.contador + 1;
		end
		else begin
			if (a^.dato.dni > dni) then
				creoA1(a^.HI,dni)
			else
				creoA1(a^.HD,dni);
		end;
	end;
end;

procedure leo (var a: artesania);
begin
readln(a.dni);
	if (a.dni <> 0) then begin
		readln(a.numero);
		readln(a.material);
	end;
end;

procedure inicializarV (var v: vector);
var
i: integer;
begin
	for i:= 1 to 8 do begin
		v[i].cantidad:= 0;
		v[i].material:= 0;
	end;
end;

procedure creoV (a: artesania; var v: vector);
begin
v[a.material].contador:= v[a.material].contador + 1;
end;

procedure generarArbol (var a1: arbol1; var v: vector);
var
arte: artesania;
begin
leo(arte);
	while (arte.dni <> 0) do begin
		creoA1(a1,arte.dni);
		creoV(arte,v);
		leo(arte);
	end;
end;

{b) Implementar un módulo que reciba el árbol generado en a) y un DNI. El módulo debe retornar la cantidad de
artesanos con DNI menor al DNI ingresado.
c) Implementar un módulo que reciba el vector generado en a), lo ordene por cantidad de artesanías de menor a
menor y retorne el nombre de material base con mayor cantidad de artesanías.}

function moduloA (a: arbol1; dni: integer): integer;
begin
	if (a = nil) then
		moduloA:= 0
	else begin
		if (a^.dato.dni < dni) then 
			moduloA:= 1 + moduloA(a^.HI,dni) + moduloA(a^.HD,dni)
		else
			moduloA:= moduloA(a^.HI,dni);
	end;
end;

procedure seleccion (var v: vector);
var
	i, j, pos: integer;
	aux: datoV; // ¡CLAVE! Muevo el registro completo, no solo el número
begin
	for i:= 1 to 7 do begin             // 1. Voy desde el primero hasta el anteúltimo (8-1)
		pos:= i;                        // 2. Asumo que el más chico es donde estoy parado
		
		for j:= i+1 to 8 do begin       // 3. Reviso todos los que están a la derecha
			if (v[j].cantidad < v[pos].cantidad) then // 4. Si encuentro alguien que vendió MENOS...
				pos:= j;                // 5. ...anoto en qué posición está el nuevo más chico
		end;
		
		// 6. Cuando termino de revisar, hago el intercambio (el Swap)
		aux:= v[pos];
		v[pos]:= v[i];
		v[i]:= aux;
	end;
end;

function moduloC (v: vector): integer;
begin
	seleccion(v);
	moduloC:= v[8].material;
end;

function caseof (x: integer): string;
begin
	case x of
		1: caseof := 'madera';
		2: caseof := 'ye';
		3: caseof := 'cer';
		4: caseof := 'vid';
		5: caseof := 'acer';
		6: caseof := 'porc';
		7: caseof := 'lana';
		8: caseof := 'cart';
	end; 	
end;

// PP
var
a1: arbol1;
v: vector;
undni, cantArtesanosDNImenor,mascant: integer;
materialMayor: string;
BEGIN
inicializarV(v);
generarArbol(a1,v);
readln(undni);
cantArtesanosDNImenor:= moduloA(a1,undni);
writeln(cantArtesanosDNImenor);
mascant:= moduloC(v);
materialMayor:= caseof(mascant);
END.


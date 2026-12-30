{El Portal de Revistas de la UNLP está estudiando el uso de sus sistemas de edición electrónica por parte
de los usuarios. Para ello, se dispone de información sobre los 3600 usuarios que utilizan el portal. De
cada usuario se conoce su email, su rol (1: Editor; 2. Autor; 3. Revisor; 4. Lector), revista en la que
participa y cantidad de días desde el último acceso.
a. Imprimir el nombre de usuario y la cantidad de días desde el último acceso de todos los usuarios
de la revista Económica. El listado debe ordenarse a partir de la cantidad de días desde el último
acceso (orden ascendente).
b. Informar la cantidad de usuarios por cada rol para todas las revistas del portal.
c. Informar los emails de los dos usuarios que hace más tiempo que no ingresan al portal.}
program punto13;
type

rango_rol = 1..4;
 
usuario = record
	email: string;
	rol: rango_rol;
	revista: string;
	dias: integer; 
end;

vCont = array[1..4] of integer;  // vector contador

vector = array [1..3600] of usuario;  // se dispone

usu = record // usuarios de la revista Económica
	nombre: string;
	dias: integer;
end; 

lista = ^nodo;
nodo = record
	dato: usu;
	sig: lista;
end;

procedure inicializoV (var v: vector; var vC: vCont);
var
i: integer;
begin

for i:= 1 to 3600 do begin
	v[i].dias:= 0;
	v[i].email:= '-';
	v[i].revista:= '-';
end;

for i:= 1 to 4 do
	vC[i]:= 0;

end;

procedure cargoV (var v: vector);  // se dispone
begin
end;

procedure insertarOrdenado (var l: lista; u: usu);
var
nue,act,ant: lista;
begin

new(nue);
nue^.dato:= u;

act:= l;
ant:= l;

while (act <> nil) and (act^.dato.dias < u.dias) do begin
	ant:= act;
	act:= act^.sig;
end;

if (act = L) then begin
	nue^.sig:= l;
	l:= nue;
end
else begin
	ant^.sig:= nue;
	nue^.sig:= act;
end;
	

end;

procedure actualizoMax (var mail1: string; var mail2: string; x: integer; email: string; var m1: integer; var m2: integer);
begin

	if (x > m1) then begin
		mail2:= mail1;
		mail1:= email;
		m2:= m1;
		m1:= x;
	end
	else 
	if (x > m2) then begin
		m2:= x;
		mail2:= email;
	end;
	
end;

procedure recorrerYcrear (v: vector; var l: lista; var vC: vCont; var mail1: string; var mail2:string);
var
i,m1,m2: integer;
u: usu;
begin
m1:= -1;
m2:= -1;
	for i:= 1 to 3600 do begin
		actualizoMax(mail1,mail2,v[i].dias,v[i].email,m1,m2);
		vC[v[i].rol]:= vC[v[i].rol] + 1;
		if (v[i].revista = 'Económica') then begin
			u.nombre:= v[i].email;
			u.dias:= v[i].dias;
			insertarOrdenado(l,u);
		end;
	end;
end;

procedure imprimir (l: lista);
begin
	while (l <> nil) do begin
		writeln('La empresa economist tiene un usuario con este nombre/mail: ');
		writeln(l^.dato.nombre, ' y este dias de inactividad: ');
		writeln(l^.dato.dias);
	l:= l^.sig;
	end;
end;

procedure imprimirVC (v: vCont);
var
i: integer;
begin
for i:= 1 to 4 do 
	writeln('El rol ', i, ' tiene esta cantidad de usuarios: ', v[i]);
end;

// PP
var
v: vector;
vC: vCont;
l: lista;
mail1, mail2: string;
BEGIN
l:= nil;
mail1:= '-';
mail2:= '-';
inicializoV(v,vC);
cargoV(v); 			// se dispone
recorrerYcrear(v,l,vC,mail1,mail2);
imprimir(l);
imprimirVC(vC);
writeln('El email con mas dias ausente es: ', mail1, ' y el segundo con mas dias ausente es: ', mail2);
END.

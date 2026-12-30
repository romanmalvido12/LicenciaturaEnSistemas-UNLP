{La Agencia Espacial Europea (ESA) está realizando un relevamiento de todas las sondas espaciales
lanzadas al espacio en la última década. De cada sonda se conoce su nombre, duración estimada de la
misión (cantidad de meses que permanecerá activa), el costo de construcción, el costo de
mantenimiento mensual y rango del espectro electromagnético sobre el que realizará estudios. Dicho
rango se divide en 7 categorías: 1. radio; 2. microondas; 3.infrarrojo; 4. luz visible; 5. ultravioleta;
6. rayos X; 7. rayos gamma.
Realizar un programa que lea y almacene la información de todas las sondas espaciales. La lectura
finaliza al ingresar la sonda llamada “GAIA”
, que debe procesarse.
Una vez finalizada la lectura, informar:
a. El nombre de la sonda más costosa (considerando su costo de construcción y de mantenimiento).
b. La cantidad de sondas que realizarán estudios en cada rango del espectro electromagnético.
c. La cantidad de sondas cuya duración estimada supera la duración promedio de todas las sondas.
d. El nombre de las sondas cuyo costo de construcción supera el costo promedio entre todas las
sondas.
Nota: para resolver los incisos a), b), c) y d), la lista debe recorrerse la menor cantidad de veces posible}
program punto6;
type

rangoE = 1..7;

sonda = record
	nombre: string;
	duracion: integer;
	costoConst: real;
	costoMant: real;
	rangoEspectro: rangoE;
end;

lista = ^nodo;
nodo = record
	dato: sonda;
	sig: lista;
end;

vContador = array[1..7] of integer;

procedure inicializoV (var v: vContador);
var
i: integer;
begin
for i:= 1 to 7 do
	v[i]:= 0;
end;

procedure agregarAdelante (d: sonda; var l: lista);
var
nue: lista;
begin
new(nue);
nue^.dato:= d;
nue^.sig:= l;
l:= nue;
end;

procedure leo (var s: sonda);
begin
writeln('Ingrese el nombre del sonda: ');readln(s.nombre);
writeln('Ingrese la duracion del sonda: ');readln(s.duracion);
writeln('Ingrese el costo de Construccion del sonda: ');readln(s.costoConst);
writeln('Ingrese el costo de Mantenimiento del sonda: ');readln(s.costoMant);
writeln('Ingrese el rango de espectro del sonda: ');readln(s.rangoEspectro);
end;

procedure lectura (var l: lista);
var
s: sonda;
begin
repeat
	leo(s);
	agregarAdelante(s,l);
until (s.nombre = 'GAIA');
end;

procedure recorro (l: lista; var costosa: string; var v: vContador; var totalSondas: integer; var sumaDuracion: integer; var costoTotal: real);
var
maxCostosa: real;
begin
maxCostosa:= -999;
while (l <> nil) do begin
	if ((l^.dato.costoConst + l^.dato.costoMant) > maxCostosa) then begin
		maxCostosa:= (l^.dato.costoConst + l^.dato.costoMant);   //a
		costosa:= l^.dato.nombre;
	end;
	v[l^.dato.rangoEspectro]:= v[l^.dato.rangoEspectro] + 1; //b
	sumaDuracion:= sumaDuracion + l^.dato.duracion;          //c
	totalSondas:= totalSondas + 1;
	costoTotal:= costoTotal + l^.dato.costoConst + l^.dato.costoMant;
		l:= l^.sig;
end;
end;

procedure calculoPromYrecorro (l: lista; sumaDuracion,totalSondas: integer; var cantSondasProm: integer; costoTotal: real);
var
p,p2: real;
begin
p:= sumaDuracion / totalSondas;
p2:= costoTotal / totalSondas;
while (l <> nil) do begin
	if (l^.dato.duracion > p) then
		cantSondasProm:= cantSondasProm + 1;
	if (l^.dato.costoConst > p2) then
		writeln('El nombre de esta zonda paso el costo promedio de las zondas (ambos costos sumados)', l^.dato.nombre);
	l:= l^.sig;
end; 
end;

procedure informarVector(v: vContador);
var i: integer;
begin
    writeln('--- Cantidad por Espectro ---');
    for i:= 1 to 7 do 
        writeln('Rango ', i, ': ', v[i]);
end;

// PP
var
l: lista;
costosa: string;
v: vContador;
cantSondasProm, sumaDuracion, totalSondas: integer;
costoTotal: real;
BEGIN
costoTotal:= 0.0;
cantSondasProm:= 0;
totalSondas:= 0;
sumaDuracion:= 0;
costosa:= 'ninguna';
l:= nil;
inicializoV(v);
lectura(l);
recorro(l,costosa,v,sumaDuracion,totalSondas,costoTotal);   // obtengo A y lleno el vector de B
writeln('La sonda mas costosa es: ', costosa); // A imprimo
informarVector(v);                             // B imprimo
calculoPromYrecorro(l,sumaDuracion,totalSondas,cantSondasProm,costoTotal);  // D
writeln('La cantidad de sondas con duracion mayor al promedio de todas es: ', cantSondasProm);// C
END.

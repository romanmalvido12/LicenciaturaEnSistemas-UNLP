{2.- Escribir un programa que:
a. Implemente un módulo recursivo que genere y retorne una lista de números enteros “random” en el rango 100-200. Finalizar con el número 100.
//La lista tendra un numero random de nodos con numeros entre el 100 y el 200 (ambos inclusive, 101 numeros) que se deja de llenar cunado se lee el 100.
b. Un módulo recursivo que reciba la lista generada en a) e imprima los valores de la lista en el mismo orden que están almacenados.
c. Implemente un módulo recursivo que reciba la lista generada en a) e imprima los valores de la lista en orden inverso al que están almacenados.
d. Implemente un módulo recursivo que reciba la lista generada en a) y devuelva el mínimo valor de la lista.
e. Implemente un módulo recursivo que reciba la lista generada en a) y un valor y devuelva verdadero si dicho valor se encuentra en la lista
o falso en caso contrario.}

program practica2ejercicio2;
type

lista = ^nodo;
nodo = record
	dato: integer;
	sig: lista;
end;

procedure agregarAdelante (var L : lista; n : integer);
var
nue: lista;
begin
new(nue);
nue^.dato:= n;
nue^.sig:= l;
l:= nue;
end;

procedure generarListaRecursiva(var l : lista);
var
nro: integer;
begin
	nro:= 100 + Random(201 - 100);
	agregarAdelante(l,nro);
	if (nro <> 100) then           //caso base, dejo de usar la recursividad cuando el nro es 100
		generarListaRecursiva(l);  //en otras palabras, agrego nuevos nodos a la lista mientras el ultimo agregado no sea 100
end;                               //de esta forma me aseguro que, aunque el primero sea 100 lo voy a agregar pero dejo de usar la recursividad

procedure generarLista (var L : lista);
begin
Randomize;
generarListaRecursiva(L);
end;

procedure imprimirComun (L : lista);
begin
	while (L <> nil) do begin
		write('|');
		write(L^.dato);
		write('|');
		L:= L^.sig;
	end;
end;

procedure imprimirListaRecursiva (l : lista);
begin
	if (l <> nil) then begin
		write('|');
		write(l^.dato);
		write('|');
		l:= l^.sig;
		imprimirListaRecursiva(l);
	end;
		
end;

procedure imprimirLista (L : lista);
var
p : lista;
begin
writeln('-----');
p:= L;
imprimirListaRecursiva(p);
end;

function calcular (a,b: integer): integer;
begin
	if (a < b) then
		calcular:= a
	else
		calcular:= b;
end;

function devolverMinimo (l : lista): integer;
begin
	if (l = nil) then       // En el caso base (cuando termino de recorrer la lista) inicializo el minimo en 9999 para que, en
							//los llamados anteriores los cuales entraron en el else, tengan en la funcion calcular con quien comparar
		devolverMinimo:= 999
	else
		devolverMinimo:= calcular(l^.dato,devolverMinimo(l^.sig));
end;

//e. Implemente un módulo recursivo que reciba la lista generada en a) y un valor y devuelva verdadero si dicho valor se encuentra en la lista
// o falso en caso contrario.}

function buscar (L : lista; var enco : boolean; x : integer ): boolean;
begin
	if (l = nil) then begin
		enco:= false;		//en el caso base inicializo el boolean
		buscar:= enco
	end
	else begin
		if (x = l^.dato) then begin
			enco:= true;
			buscar:= enco
		end
		else
			buscar(L^.sig,enco,x);
	end;
end;

// PP

var
l: lista;
valor: integer;
encontre: boolean;
begin
l:= nil;
encontre:= false;
generarLista(l);
imprimirComun(l);
imprimirLista(l);
writeln('El minimo de la lista es: ', devolverMinimo(l));   //devolver minimo es una funcion recursiva
writeln('Ingrese el valor a buscar: '); readln(valor);
buscar(l,encontre,valor);
if (encontre) then
	writeln('El numero: ',valor, ' fue encontrado')
else
	writeln('El numero: ',valor, ' NO fue encontrado');
end.



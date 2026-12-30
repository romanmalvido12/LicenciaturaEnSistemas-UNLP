// Programa Agregar Adelante
// Modulos: CargarLista (agregarAdelante, leerJugador)
program listitas;
type
jugador = record            //lista de registros
	dni: integer;
	nonyAp: string[30];
	altura: integer;
end;

lista = ^nodo;             //lista solo es un puntero al primer nodo, luego sig contiene la direccion del siguiente nodo
nodo = record               
	dato: jugador;
	sig: lista;
end;

// 1.1 - Agregar adelante  (4) 
procedure agregarAdelante (jj : jugador; var LL : lista);
var
  nue: lista;                   // este puntero a nodo "nue" se borra cada vez que se ejecuta el procedure PERO el nodo ya fue creado en la memoria
                               //dinamica y L sigue teniendo la direccion de "nue"
begin
  new(nue);                  // Reservo memoria para el nodo nuevo, porque "nue" es de tipo "lista" y lista apunta a un nodo
  nue^.dato:= jj;           // Mando el jugador leido al nuevo nodo
  nue^.sig:= LL;           // Mando a siguiente lo que esta en "L". Enlazo al nodo anterior (si lo hay) si es el primero sabemos que L sera NIL.
  LL:= nue;               // Actualizo "L".  El nuevo "primer nodo" es ahora la cabeza por lo que L pasa a ser la direccion de nue
end;
// 3- Es par
function esPar(num : integer) : boolean;
begin
	esPar:= num mod 2 = 0;
end;
// 2 - RECORRER LISTA BUSCANDO DNI PAR (Contador de DNI pares)
function cantDNIPar (L : lista) : integer;
var
  cant: integer;
begin
  cant:= 0;
  while (L <> nil) do begin
	if (esPar(L^.dato.dni)) then
		cant:= cant + 1;
	L:= L^.sig;
  end;
  cantDNIPar:= cant;
end;



// 1.2 - Leer Jugador
procedure leerJugador (var j : jugador);          //solo llena un registro
begin
	writeln ('Ingrese DNI');
	readln(j.dni);
	if (j.dni <> 0) then begin
		writeln ('Ingrese el nombre y apellido');
		readln(j.nonyAp);
		writeln('Ingrese la altura en cm');
		readln(j.altura);
	end;
end;


// 1- Cargar Lista (contiene AgregarAdelante y LeerJugador)
procedure cargarLista (var L : lista);
var
  j: jugador;
begin
  leerJugador(j);
  while (j.dni <> 0) do begin            //condicion para no leer mas
	agregarAdelante (j,L);
	leerJugador(J);
	end;
end;



var                 // PP
  L : lista;
begin
  L:= nil;         //lista apunta a ningun lado porque no fue creado ningun nodo
  cargarLista(L);  //seria "cargar nodos"
  writeln('La cantidad de jugadores con DNI par es: ', cantDNIPar(L));
end.

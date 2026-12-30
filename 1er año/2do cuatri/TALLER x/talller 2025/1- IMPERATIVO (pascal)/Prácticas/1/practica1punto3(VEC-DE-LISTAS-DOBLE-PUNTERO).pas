{3.- Netflix ha publicado la lista de películas que estarán disponibles durante el mes de septiembre de 2025. De cada película se conoce: 
código de película, código de género (1: acción, 2: aventura, 3: drama, 4: suspenso, 5: comedia, 6: bélico, 7: documental y 8: terror) y puntaje promedio otorgado por las críticas.
Implementar un programa que invoque a módulos para cada uno de los siguientes puntos:
a. Lea los datos de películas, los almacene por orden de llegada y agrupados por código de género, y retorne en una estructura de datos
adecuada. La lectura finaliza cuando se lee el código de la película -1.
//Primero veo la parte que dice AGRUPAR porque ahi me esta diciendo que debo hacer una estructura para cada agrupacion (para cada codigo de genero)
//y que dentro de cada genero se almacenan por orden de llegada (agregar atras)
//Tendremos un vector de 8 posiciones que representan los generos y dentro de cada posicion habra una lista de peliculas
b. Genere y retorne en un vector, para cada género, el código de película con mayor puntaje obtenido entre todas las críticas, a partir de la estructura generada en a)..
c. Ordene los elementos del vector generado en b) por puntaje utilizando alguno de los dos métodos vistos en la teoría.
d. Muestre el código de película con mayor puntaje y el código de película con menor puntaje, del vector obtenido en el punto c).}

program practica1ejercicio3;
type
rangoGenero = 1..8;

pelicula = record
	codPelicula: integer;
	codGenero: rangoGenero;
	puntaje: real;
end;

lista = ^nodo;
nodo = record
	dato: pelicula;
	sig: lista;
end;

listaDoblePuntero = record
	l: lista;
	ult: lista;
end;

registroD = record
	Pmaximo: real;
	Cmaximo: integer;
end;

vector = array [rangoGenero] of listaDoblePuntero;
vector2 = array [rangoGenero] of registroD;

procedure inicializarV (var vec: vector; var V2 : vector2);
var
i: rangoGenero;
begin
	for i:= 1 to 8 do begin
		vec[i].l:= nil;
		vec[i].ult:= nil;
		V2[i].Cmaximo:= -999;
		V2[i].Pmaximo:= -999;
	end;
end;

procedure leerPelicula (var p: pelicula);
begin
writeln('Ingrese el codigo de la pelicula'); readln (p.codPelicula);
	if (p.codPelicula <> -1) then begin
		writeln('Ingrese el codigo de genero'); readln (p.codGenero);
		writeln('Ingrese el puntaje'); readln (p.puntaje);
	end;
end;

procedure agregarAtras (var listaDoble: listaDoblePuntero; p : pelicula);  //Esto debe agregar atras sin recorrer toda la lista, necesito una estructura que guarde el puntero ult de cada genero
var
nue: lista;
begin
new(nue);
nue^.dato:= p;
nue^.sig:= nil;
	if (listaDoble.l = nil) then begin	// Si L es nil (o sea, no hay nodos todavia) entoces el unico nodo que hay es el 1ro y el ultimo por lo que L y ULT = nue
		listaDoble.l:= nue;
		listaDoble.ult:= nue;
	end
	else begin
		listaDoble.ult^.sig:= nue; 			// Si la lista ya tiene nodos entonces el campo sig del ultimo nodo leido (seria el anterior a este nuevo) deja de ser NIL (final de la lista) y pasa a ser este que leimos, por lo que debe contener la direccion de este nuevo nodo en sig.
		listaDoble.ult:= nue; 			   	// Por ultimo, siempre al leer un nuevo nodo, debo avisarle al puntero ult que este es el ultimo leido (nue).		
		end;
end;

procedure cargarDatos (var vec: vector);
var
peli: pelicula;
begin
leerPelicula(peli);
	while (peli.codPelicula <> -1) do begin
		agregarAtras(vec[peli.codGenero],peli); //uso el campo codGenero del registro peli leido para usarlo como indice del vector y de esta forma pasar el registro que tiene los 2 punteros correspondiente a ese genero, ademas paso el registro entero para insertarlo atras.
		leerPelicula(peli);
	end;
end;

procedure maximo (var mT : real; var cT: integer; mL : real; cL: integer);
begin
	if (mL > mT) then begin
		mT:= mL;
		cT:= cL;
	end;
end;

procedure seleccionV (var v: vector2);
var
i,j,pos: integer;
item: registroD;    //Registro temporal, luego ordeno por codigo
begin
	for i:= 1 to (8 - 1) do begin         // busca el minimo guarda su posicion en pos
		pos:= i;
			for j:= i+1 to 8 do begin
				if (v[j].Pmaximo < v[pos].Pmaximo) then
					pos:= j;
			end;
	//ya encontrada la posicion del minimo hago el cambio
	item:= v[pos];
	v[pos]:= v[i];
	v[i]:= item;
	end;
end; 

procedure generarV2 (var V2 : vector2; V : vector);
var
i,cod: integer;
max: real;
{aux: lista; //Sin esto esta bien porque paso por referencia el vector pero, para mas eficiencia de memoria y por si quiero seguir usando el vector dentro en el modulo, debo usar un puntero auxiliar para recorrer. Es una buena practica}
begin
	for i:= 1 to 8 do begin   //para cada genero
	max:= -9999;
	cod:= 0;
		while (V[i].l <> nil) do begin   //para cada nodo de ese genero
			maximo(max,cod,V[i].l^.dato.puntaje,V[i].l^.dato.codPelicula);
			v[i].l:= v[i].l^.sig;
		end;
		V2[i].Cmaximo:= cod;
		V2[i].Pmaximo:= max; 
	end;
end;

procedure imprimirV2 (v : vector2);
begin
writeln('El código de película con mayor puntaje es: ',v[8].Cmaximo);
writeln('El código de película con menor puntaje es: ',v[1].Cmaximo);
end;

// PP

var
v: vector;   //no es necesario poner una var de lista porque la lista esta en el vector;
v2: vector2;
begin
inicializarV(v,v2);
cargarDatos(v);
generarV2(v2,v);
seleccionV(v2);
imprimirV2(V2);
end. 








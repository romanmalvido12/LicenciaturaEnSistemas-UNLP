																																																					{
TEMA 1 - CADP 2024
29/6/2024


Un supermercado está procesando las compras que realizaron sus clientes. Para ello, DISPONE de una estructura de datos 
con todas las compras, """SIN UN ORDEN EN PARTICULAR""".                                                                                               (la estructura, array o lista, esta desordenada)
  De cada compra se conoce código, mes, año (entre 2014 y 2024), monto y el DNI del cliente. Un cliente puede haber realizado más de una compra.       (registro)
  Realizar un programa lea de teclado un año y luego:                                                         									       (pp)
  
a. Almacene en otra estructura de datos las compras realizadas en el año leído. Esta estructura debe quedar """"ordenada por DNI del cliente""""       (corte de control) (otra lista pero esta vez ordenada por DNI)



b. Una vez almacenada la información, procese los datos del inciso a. e informe: 																	   (como la lista nueva esta ordenada uso un corte de control para recorrer y sacar datos)
	1. Para cada cliente, el monto total facturado entre todas sus compras.
	2. Los dos meses con menor facturación.
	3. COMPLETO: La cantidad de compras con código múltiplo de 10.     																																							}


//ANALISIS DE CONSIGNA: "Sin un orden en particular"							   = se dispone una lista desordenada
//                  	"Esta estructura debe quedar ordenada por DNI del cliente" = ordeno la nueva lista con un corte de control
//RESUMEN: Tengo una lista ya dada la cual contiene compras. La consigna pide recorrerla y generar una nueva que contenga las compras solo de un anio (ingresado por teclado)
//ordenada por dni (InsertarOrdenado).
program parcial_1;
type
rango_anios = 2014..2024;
rango_meses = 1..12;

compra = record
	codigo: integer;
	mes: rango_meses;
	anio: rango_anios;
	monto: real;
	dni: integer;
end;

lista = ^nodo;
nodo = record
	dato: compra;
	sig: lista;
end;

//vector = array[rango_meses] of real;               // vector contador para el punto b2
//procedure cargarLista (var l : lista);             // se dispone


procedure insertarOrdenado (var L : lista; c : compra);
var
nue, ant, act: lista;
begin
new(nue);
ant:= L;
act:= L;
nue^.dato:= c;
	while (L <> nil) and (L^.dato.dni < c.dni) do begin                          // ordeno la lista por dni
		ant:= act;
		act:= act^.sig;
	end;                                                                         // SALGO DEL WHILE CUANDO ENCUENTRO LA POSICION
	if (act = nue) then                                                          // si es el primer o segundo nodo L pasa a ser NUE, depende cual de los dos nodos sea menor en dni
		L:= nue
	else ant^.sig:= nue;														 // si hay 2 o mas nodos enlazo el ant^.sig al nuevo
nue^.sig:= act;                                                                  // SIEMPRE enlazo en nue^.sig al actual, sea L o sea el siguiente
end;

procedure nuevaLista (L : lista; var L2 : lista; anio : rango_anios);            // crea la nueva lista ordenada a partir de la lectura de la vieja
begin
	while (L <> nil) do begin                                                    // recorro la lista de compras vieja hasta que se termine 
		if (L^.dato.anio = anio) then                                            // si esa compra fue en el anio que busco entonces
			insertarOrdenado(L2, L^.dato);									 	 // agrego esta compra a la nueva lista ordenadamente, es decir, por dni
		L:= L^.sig;																 // paso a la siguiente compra
	end;
end;

procedure inicializarV(var v : vector);
var
i: rango_meses;
begin
for i:= 1 to 12 do
	v[i]:= 0;
end

procedure procesarL2 (L : lista);          	// B, Corte de control para recorrer
var
dniActual: integer; 					 	// Para el corte de control
montoTotal: real 					 		// B.2, acumula el total de cada DNI e informa
v: vector;                                  // B.3, vector contador en el cual cada posicion del 1 al 12 representa un mes y, alli dentro acumulo los totales 
contMultiplo10: integer;
begin
contMultiplo10:= 0;
inicializarV(v);
	while (L <> nil) do begin               // CORTE DE CONTROL, recorre la lista por dni   //Mientras que la lista no termine
		montoTotal:= 0;
		dniActual:= L^.dato.dni;
			while (L <> nil) and (dniActual = L^.dato.dni) do begin
				montoTotal:= montoTotal + L^.dato.monto;
				v[L^.dato.mes]:= v[L^.dato.mes] + L^.dato.monto;
				if (L^.dato.codigo mod 10 = 0) then
					contMultiplo10:= contMultiplo10 + 1;
				L:= L^.sig;
			end;
	writeln('El monto de este dni fue de: 'montoTotal);
	end;
writeln(contMultiplo10);
recorrerVector(v);                          // B
end;

procedure recorrerVector (V : vector);      // B
var
i, mes1, mes2:= rango_meses;
min1, min2:= real;
begin
min1:= 9999;
min2:= 9999;
	for i:= 1 to 12 do begin
		if (min1 < v[i]) then begin
			min2:= min1;
			mes2:= mes1;
			min1:= v[i];
			mes1:= i;
		end;
		else if (min2 < v[i]) then begin
				min2:= v[i];
				mes2:= i;
			 end;
	end;
writeln(mes1, mes2);
end;



//PP
var
anio: rango_anios;
L1, L2: lista;
begin
L1:= nil;
// cargarLista(L1); 								   // se dispone
L2:= nil;
writeln('Ingrese un año'); readln(anio);
nuevaLista(L1, L2, anio);
procesarL2(L2);
end.

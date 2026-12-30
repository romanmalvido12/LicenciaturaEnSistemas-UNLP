{2.- El administrador de un edificio de oficinas cuenta, en papel, con la información del pago de las expensas de dichas oficinas.
Implementar un programa que invoque a módulos para cada uno de los siguientes puntos:
a. Genere un vector, sin orden, con a lo sumo las 300 oficinas que administra. De cada oficina se ingresa el código de identificación, 
DNI del propietario y valor de la expensa. La lectura finaliza cuando se ingresa el código de identificación -1, el cual no se procesa.
b. Ordene el vector, aplicando el método de inserción, por código de identificación de la oficina.
c. Ordene el vector aplicando el método de selección, por código de identificación de la oficina.}


program practica1punto2;

const
dimF = 300;

type
rangoVector = 0..dimF;

oficina = record
	codigo: integer;
	dni: integer;
	expensas: real;
end;

vector = array [1..dimF] of oficina;

procedure leerOficina (var o: oficina);
begin
writeln('Ingresar codigo de la oficina'); readln(o.codigo);
	if (o.codigo <> -1) then begin
		writeln('Ingresar dni del cliente'); readln(o.dni);
		writeln('Ingrese el valor de la expensa'); readln(o.expensas);
	end;
end;

procedure inicializarV (var vec: vector);
var
i: integer;
begin
for i:= 1 to dimF do begin
	vec[i].codigo:= 0;
	vec[i].dni:= 0;
	vec[i].expensas:= 0;
	end;
end;

procedure cargarV (var vec: vector; var dL: rangoVector);  //dimL se usa como indice en el while
var
ofi: oficina;
begin
dL:= 0;  //inicializo en 0 porque lo primero que hago cuando entra al bucle es agregar 1 a la dL
leerOficina(ofi);
	while (ofi.codigo <> -1) and (dL < dimF) do begin   //entro al while con el indice anterior al que voy a agregar por lo cual uso (dL < dimF) porque
		//cuando guarde el ultimo elemento (dL = 300) no debo entrar al while porque dentro hace dL + 1 y se guardaria el 301 para el cual no hay lugar.
		dL:= dL + 1;
		vec[dL]:= ofi;
		leerOficina(ofi);
	end;
end;

procedure imprimirV (v: vector; dimL: rangoVector);
var
i: integer;
begin
	for i:= 1 to dimL do begin
		writeln(v[i].codigo);
		writeln(v[i].dni);
		writeln(v[i].expensas);
	end;
end;

procedure insercionV (var v: vector; dL: rangoVector);
var
i,j: integer;  //i recorre la parte no ordenada (for), j recorre la parte ordenada buscando la posicion
actual: oficina;
begin
	for i:= 2 to dL do begin     //el primero no se analiza porque no tiene con quien compararse, el analisis del 2do ya ordena a los 2
		actual:= v[i];      	 //variable temporal que guarda el registro entero en la posicion a insertar el menor
		j:= i - 1;               //asigno a j como el anterior de i, siempre j sera el anterior a i
			while (j > 0) and (v[j].codigo > actual.codigo) do begin  // NO COMPARO DESDE EL 1 HASTA i sino que compraro de DERECHA a IZQUIERDA  //mientras que ACT sea MENOR a lo que voy leyendo sigo recorriendo hacia la izquierda y haciendo lugar
			//para ir corriendo al resto una posicion hacia la derecha y hacer lugar para donde tenga que ir el codigo
			//RESUMEN: mientras que ACT sea MENOR a lo que voy leyendo sigo recorriendo hacia la izquierda y haciendo lugar
				v[j+1]:= v[j];   //como no encontre la posicion para insertar actual, corro a la derecha el contenido codigo del vector
				j:= j - 1;   //j decrece para comparar con el siguiente, por eso j para entrar en el while tiene que ser mayor a 0.
			end;
		v[j+1]:= actual; //Cuando el bucle while termina, significa que ya encontramos el lugar correcto para actual. La posición j+1 es donde debemos insertarla, 
		//porque en j+1 esta el hueco que hicimos la ultima vez que entramos al while. No es j porque en j esta el elemento con el que estamos comparando para ver si es mayor a actual y hacer un hueco.
	end;
end;

procedure seleccionV (var v: vector; dL: rangoVector);
var
i,j,pos: integer;
item: oficina;    //Registro temporal, luego ordeno por codigo
begin
	for i:= 1 to (dL - 1) do begin         // busca el minimo guarda su posicion en pos
		pos:= i;
			for j:= i+1 to dL do begin
				if (v[j].codigo < v[pos].codigo) then
					pos:= j;
			end;
	//ya encontrada la posicion del minimo hago el cambio
	item:= v[pos];
	v[pos]:= v[i];
	v[i]:= item;
	end;
end;

//PP
var
v: vector;
dL: rangoVector;
begin
inicializarV(v);
cargarV(v,dL);
imprimirV(v,dL);
insercionV(v,dL);
seleccionV(v,dL);
end.

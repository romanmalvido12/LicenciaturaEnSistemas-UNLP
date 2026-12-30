{1.- Implementar un programa que invoque a los siguientes modulos.
a. Un modulo recursivo que retorne un vector de a lo sumo 15 numeros enteros (random) mayores a 10 y menores a 155 (incluidos ambos). La carga finaliza con 
el valor 20.
// ¿Que hace Randomize? "Randomize" funciona mezclando la lista aleatoria por defecto que trae pascal, es decir, cada vez que lo llamamos se genera una secuencia de numeros randoms distinta
// ¿Donde lo tengo que llamar? Lo recomendable es llamarlo una sola vez en el PP y listo.
// ¿Como asigno a una variable un numero random? Usando "Random(100)" le asignamos a cualquier variable un numero entre 0 y 99.
b. Un modulo NO recursivo que reciba el vector generado en a) e imprima el contenido del vector.
c. Un modulo recursivo que reciba el vector generado en a) e imprima el contenido del vector.
d. Un modulo recursivo que reciba el vector generado en a) y devuelva la suma de los valores pares contenidos en el vector.
e. Un modulo recursivo que reciba el vector generado en a) y devuelva el maximo valor del vector.


f. Un m�dulo recursivo que reciba el vector generado en a) y un valor y devuelva verdadero si dicho valor se encuentra en el vector o falso en caso contrario.
g. Un m�dulo que reciba el vector generado en a) e imprima, para cada n�mero contenido en el vector, sus d�gitos en el orden en que aparecen en el n�mero. 
Debe implementarse un m�dulo recursivo que reciba el n�mero e imprima lo pedido. Ejemplo si se lee el valor 142, se debe imprimir 1  4  2
}

Program Clase2MI;

const dimF = 15;                										  // A vector
      min = 10;															  // A numero minimo random
      max = 155;														  // A numero maximo random
type vector = array [1..dimF] of integer;  		    					  // A Vector de numeros enteros randoms
     

procedure inicializarV (var v: vector; dF: integer);
var
i: integer;
begin
	for i:= 1 to dF do
		v[i]:= 0;
end;



procedure CargarVectorRecursivo (var v: vector; var dimL: integer);
var 
valor: integer;															  // Variable de valor random <> 20
begin
	valor:= min + Random(max - min + 1);  							  	  // Minimo (10) + un  random entre 1 y la diferencia entre max y min (145).
		if ((valor <> 20 ) and (dimL < dimF)) then begin 		 	  	  // Carga de vector normal hasta que se ingrese 20 o se llene el vector
			dimL:= dimL + 1;							  				  // Inicializo en el PP en 0 dimL porque primero sumo 1 antes de usarlo como indice
			v[dimL]:= valor;
			CargarVectorRecursivo (v, dimL); 			  				  // Recursividad con caso base implicito, termina cuando se llene el vector o se genere un nro 20
        end;
end;
 
procedure CargarVector (var v: vector; var dimL: integer); 				  // Es una buena practica tener la recursividad dentro de otro modulo para que no haya errores al momento de ejecución
begin
  dimL:= 0;
  CargarVectorRecursivo (v, dimL);
end;
 
procedure ImprimirVector (v: vector; dimL: integer);
var
   i: integer;
begin
     for i:= 1 to dimL do
         write ('----');
     writeln;
     write (' ');
     for i:= 1 to dimL do begin
        write(v[i], ' | ');
     end;
     writeln;
     for i:= 1 to dimL do
         write ('----');
     writeln;
     writeln;
End;     

procedure ImprimirVectorRecursivo (v: vector; dimL: integer);  // IMPRIMIR EN ORDEN CONTRARIO: (Lo cual es lo mismo solo que imprimo primero el 15 y ultimo el 1) 
// Imprimir recursivamente un vector haciendo primero el imprimir significa que voy imprimiendo desde la ultima posicion de
// vector porque uso la dimL y la voy achicando hasta el primer elemento del vector, es decir, imprimo hasta que llego a la pos 1 lo cual se hace con "if dimL > 0"

//AHORA, si quiero imprimir en orden tengo que hacer esta forma, primero antes del write llamo recursivamente al modulo hasta que encuentre que dimL = 0 entonces se van desapilando las llamadas e imprime
//primero la ultima que se ejecutó, es decir, cuando dimL = 1.
begin
	if (dimL > 0) then begin
		ImprimirVectorRecursivo(v,dimL -1);
		writeln('El vector en la posicion: ', dimL, ' tiene el numero: ',v[dimL]);
	end;
end;

function SumarRecursivo (v: vector; pos, dimL: integer): integer;
Begin
    if (pos <= dimL)then begin
		if (v[pos] mod 2 = 0)then										  //suma solo si es par			
			SumarRecursivo:= SumarRecursivo (v, pos + 1, dimL) + v[pos] 
		else 
			SumarRecursivo:= SumarRecursivo (v, pos + 1, dimL)		      //su no llama devuelta a recursivo de la sig posicion pero sin sumar
	end
	else 
		SumarRecursivo:=0   											  //punto de parada de la recursión. Solo corta cuando se acaba el vector
end;

function Sumar (v: vector; dimL: integer): integer;  					  //Buena practica que la funcion sumar contenga el sumar recursivo y obtenga la suma requerida para devolverla al PP
var pos: integer; 									   					  //Indice temporal para recorrer las posiciones e ir preguntando si es par
begin
 pos:= 1;
 Sumar:= SumarRecursivo (v, pos, dimL);
end;

function  ObtenerMaximoRecursivo (v: vector; dimL, pos: integer): integer;
var
max: integer;
begin
	if (pos > dimL) then 
		ObtenerMaximoRecursivo:= -1                                 	  //empiezo con el caso base, es decir, cuando termino de recorrer el vector
	else begin
			max:= ObtenerMaximoRecursivo(v,dimL,pos+1);           		  //guardo en max el resultado recursivo
			if (v[pos] > max) then
				ObtenerMaximoRecursivo:= v[pos]							  //si es mayor devuelvo el nuevo maximo que esta en esa pos del vector
			else
				ObtenerMaximoRecursivo:= max; 							  //si no (es menor) devuelvo el maximo que sigue siendo el establecido en max
	end;
end;

function  ObtenerMaximo (v: vector; dimL: integer): integer;   			  //  Aqui solo declaro posicion para recorrer el vector
var
pos: integer;
begin
  pos:= 1;
  ObtenerMaximo:= ObtenerMaximoRecursivo(v,dimL,pos);
end;

     
{function  BuscarValor (v: vector; dimL, valor: integer): boolean;
begin
  
end; 

procedure ImprimirDigitos (v: vector; dimL: integer);
begin    
       
end;} 

/////////////////////////////////////////////////////////////////// 	 PP

var dimL, suma, maximo: integer; 
	//valor: integer;
    v: vector;
    //encontre: boolean;
Begin 
  Randomize;															  // A
  inicializarV(v,dimF);													  // A
  CargarVector(v,dimL);                                   			      // A
  
  if (dimL = 0) then writeln ('--- Vector sin elementos ---')
                else begin
                       ImprimirVector (v, dimL);
                       ImprimirVectorRecursivo (v, dimL); 
                     end;
  writeln;
  writeln;                   
  suma:= Sumar(v, dimL);
  writeln;
  writeln;
  writeln('La suma de los valores del vector es ', suma); 
  writeln;
  writeln;
  maximo:= ObtenerMaximo(v, dimL);
  writeln;
  writeln;
  writeln('El maximo del vector es ', maximo); 
  writeln;
  writeln;
  {write ('Ingrese un valor a buscar: ');
  read (valor);
  encontre:= BuscarValor(v, dimL, valor);
  writeln;
  writeln;
  if (encontre) then writeln('El ', valor, ' esta en el vector')
                else writeln('El ', valor, ' no esta en el vector');
                
  writeln;
  writeln;
  ImprimirDigitos (v, dimL);}
end. 





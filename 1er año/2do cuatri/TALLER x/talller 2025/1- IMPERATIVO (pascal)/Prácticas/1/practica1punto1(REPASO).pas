{{Se desea procesar la información de las ventas de productos de un comercio (como máximo 50). // vector dF=50
Implementar un programa que invoque los siguientes módulos:

a. Un módulo que guarde la información de las ventas en un vector. De cada venta se conoce el día de la venta, código del producto 
(entre 1 y 15) y cantidad vendida (como máximo 99 unidades). 
	!!!  El código y el dia deben generarse automáticamente (random) y la cantidad se debe leer.
	!!!  El ingreso de las ventas finaliza con el día de venta 0 (no se procesa).
b. Un módulo que muestre el contenido del vector resultante del punto a).
c. Un módulo que ordene el vector de ventas por código.
d. Un módulo que muestre el contenido del vector resultante del punto c).
e. Un módulo que elimine, del vector ordenado, las ventas con código de producto entre dos valores que se ingresan como parámetros. 



f. Un módulo que muestre el contenido del vector resultante del punto e).
g. Un módulo que retorne la información (ordenada por código de producto de menor a mayor) de cada código par de producto junto a 
la cantidad total de productos vendidos.
h. Un módulo que muestre la información obtenida en el punto g]}



program Clase1MI;
const dimF = 50;
type dias = 0..31;
     rango1 = 1..15;  //rango de codigo
     rango2 = 1..99;  //rango de maximas ventas
     rango3 = 0..dimF;
     
     venta = record             //registro que guardo en el vector
                dia: dias;
				codigoP: rango1;
				cantidad: rango2;
			 end;
			 
	 vector = array [1..dimF] of venta;   //vector de ventas (max 50)
	 
	 
	
	 elemento = record
	              codigoP: rango1;
	              cantTotal: integer;
	            end;
	 lista = ^nodo;
	 nodo = record
	          dato: elemento;
	          sig: lista;
	        end;

procedure AlmacenarInformacion (var v: vector; var dimL: rango3);
  
  
  
  procedure LeerVenta (var v: venta);    //procedure que solo lee ventas, es llamado varias veces por el q carga el vector
  begin
    Randomize;          //inicializo los numeros random
    write ('Dia: ');
    v.dia:= random(31) + 1;
    write(v.dia);
        if (v.dia <> 0) then begin
           write ('Codigo de producto: ');
           v.codigoP:= random(16) + 1;
           writeln (v.codigoP);
           write ('Ingrese cantidad (entre 1 y 99): ');
           readln (v.cantidad);
		end;
  end;

procedure crearVector (var unaVenta: venta);   //recibe el vector ya leido y lo agrega
begin
    dimL := 0;
    LeerVenta (unaVenta);    //leo
    while (unaVenta.dia <> 0) and ( dimL < dimF ) do begin  
       dimL := dimL + 1;        //primero sumo 1 a la dimL para no sobreescribir el anterior
       v[dimL]:= unaVenta;      //agrego al vector en esta nueva posicion el registro leido
       LeerVenta (unaVenta);    //leo de vuelta
    end;
end;

procedure ImprimirVector (v: vector; dimL: rango3);  //por valor porque solo lo leo al vector
var
   i: integer;
begin
     write ('-');
     for i:= 1 to dimL do begin // B
     write ('En la posicion: ', i, 'del vector hubo una compra el dia', v.dia);
     writeln('La cantidad de ese producto fue de: ', v.cantidad);
     write ('EL Codigo del producto aleatorio fue: ', v.codigoP);
     end;
     for i:= 1 to dimL do begin      // D
        if(v[i].codigoP <= 9)then
            write ('0');
        write(v[i].codigoP, ' | ');
     end;
     writeln;
     writeln;
     write ('Cantidad:| ');
     for i:= 1 to dimL do begin
        if (v[i].cantidad <= 9)then
            write ('0');
        write(v[i].cantidad, ' | ');
     end;
     writeln;
     write ('         -');
     for i:= 1 to dimL do
         write ('-----');
     writeln;
     writeln;
End;

procedure Ordenar (var v: vector; dimL: rango3); //SELECCIÓN

var i, j, pos: rango3;  //i para el for, j para el segundo for, pos para guardar el minimo 
item: venta; //registro temporal para intercambio de lugar
		
begin
for i:= 1 to (dimL - 1) do begin //i es la posicion en la que voy a ubicar al menor codigo encontrado en el vec, en la 1ra vuelta es la posicion 1 por lo q en esa 
//posicion ubico al menor encontrado en el vec, en el segundo for (i=2) busca el 2do mas chico (a partir de ese segundo porque el 1ro ya 
//esta ordenado como el menor de todos) y lo ubica en la segunda posicion
	pos := i;   //pos guarda i que es la posicion del vector que tiene al ultimo menor encontrado
		for j := i+1 to dimL do // j comienza comparando al segundo con el primero, y siempre pregunta x el sig comparado con el ant
			if (v[j].codigoP < v[pos].codigoP) then   //j= i+1, si el codigo siguiente es menor al primero (q todav no se ordeno)
				pos:=j;    // entonces pos (q guarda el menor del vec) pasa a ser v[j].codigoP
						   // y asi recorre todo el vector buscando el menor comparando siempre el siguiente de i (j) con i (anterior a j)
		//sale de este for cuando se recorre entero el vector por la dimL		
		item := v[pos];    //guardo el registro con el cod menor que hay en pos que es el menor q encontré  
		v[pos] := v[i];    //pongo en esa posicion random lo que habia en i
		v[i] := item; 	   //guardo en la posicion menor el valor del menor q encontré (item)
   end;
end;


procedure Eliminar (var v: vector; var dimL: rango3; valorInferior, valorSuperior: rango1);  //E: borra los codigos entre 2 parametros leidos x teclado

  function BuscarPosicion (v: vector; dimL: rango3; elemABuscar: rango1): rango3;
  var pos: rango3;
  begin
    pos:= 1;
    while (pos <= dimL) and (elemABuscar > v[pos].codigoP) do
       pos:= pos + 1;
    if (pos > dimL) then BuscarPosicion:= 0
                    else BuscarPosicion:= pos;
  end;
  
  function BuscarPosicionDesde (v: vector; dimL, pos : integer; elemABuscar: rango1): rango3;
  begin
    while (pos <= dimL) and (elemABuscar >= v[pos].codigoP) do
       pos:= pos + 1;
    if (pos > dimL) then BuscarPosicionDesde:= dimL
                    else BuscarPosicionDesde:= pos - 1;
  end;

var posInferior, posSuperior, salto, i: rango3; 
Begin
  posInferior:= BuscarPosicion (v, dimL, valorInferior);
  if (posInferior <> 0)
  then begin
         posSuperior:= BuscarPosicionDesde (v, dimL, posInferior, valorSuperior);
         
         {Escribir el código correspondiente para hacer el corrimiento y disminuir la dimensión lógica}
         
       end;
end;

procedure GenerarLista (v: vector; dimL: rango3; var L: lista);

  procedure AgregarAtras (var L, ult: lista; elem: elemento);
  begin
    { Completar }
  end;
  
    
var i: rango3; ult: lista; e: elemento;
begin
  L:= nil; ult:= nil; i:= 1;
  while (i<= dimL) do
  begin
    e.codigoP:=  v[i].codigoP;
    e.cantTotal:= 0;
    while ((i<= dimL) and (e.codigoP =  v[i].codigoP)) do
    begin
      e.cantTotal:= e.cantTotal + v[i].cantidad;
      i:= i + 1;
    end;
    AgregarAtras (L, ult, e);
  end;
end; 

procedure ImprimirLista (L: lista);
begin
 { Completar }
end;


// Programa Principal


var v: vector;
    dimL: rango3;
    valorInferior, valorSuperior: rango1;
    L: lista;
    
Begin
  AlmacenarInformacion (v, dimL);
  writeln;
  if (dimL = 0) then writeln ('Vector sin elementos')
                else begin
                       writeln ('--- Vector ingresado --->');  // A
                       ImprimirVector (v, dimL); 			   // B
                       writeln;
                       writeln ('--- Vector ordenado --->');
                       writeln;
                       Ordenar (v, dimL);                      // C
                       ImprimirVector (v, dimL);
                       
                       
                       
                       
                       {write ('Ingrese valor inferior: ');
                       readln (valorInferior);
                       write ('Ingrese valor superior: ');
                       readln (valorSuperior);
                       Eliminar (v, dimL, valorInferior, valorSuperior);
                       if (dimL = 0) then writeln ('--- Vector sin elementos, luego de la eliminacion ---')
                                     else begin
                                            writeln;
                                            writeln ('--- Vector luego de la eliminacion --->');
                                            writeln;
                                            ImprimirVector (v, dimL);
                                            GenerarLista (v, dimL, L);
                                            if (L = nil) then writeln ('--- Lista sin elementos ---')
                                                         else begin
                                                                writeln;
                                                                writeln ('--- Lista obtenida --->');
                                                                writeln;
                                                                ImprimirLista (L);
                                                              end;
                                          end;}
                      end;
                       
end.

{Se lee información de las compras realizadas por los clientes a un supermercado en el año 2024. De cada compra se lee el código de cliente, día, número de mes y monto gastado. 
 La lectura finaliza cuando se lee el cliente con código 0.

	a) Realizar un módulo que lea la información de las compras y retorne un árbol binario de búsqueda ordenado por código de cliente. Para cada código de cliente, 
	   se debe almacenar un vector con el monto total gastado por dicho cliente en cada mes del año 2024.

	b) Realizar un módulo que reciba la estructura generada en a) y un código de cliente, y retorne el mes con mayor gasto de dicho cliente.

	c) Realizar un módulo que reciba la estructura generada en a) y un número de mes, y retorne la cantidad de clientes que no gastaron nada en dicho mes.

NOTA: Implementar el programa principal, que invoque a los incisos a, b y c.}

program Supermercado;
const
	DimF = 12;
type
	Rdia = 1..31;
	Rmes = 1..DimF;
	Tcompra = record
		codigo_cliente : integer;
		dia : Rdia;
		mes : Rmes;
		monto : real;
	end;
	Vmontos = array [Rmes] of real;
	DatoCliente = record
		codigo_cliente : integer;
		Vmeses : Vmontos;
	end;
	arbol = ^nodo;
		nodo = record
			dato : DatoCliente;
			HI : arbol;
			HD : arbol;
		end;
	procedure LeerCompra (var c : Tcompra);
	begin
		c.codigo_cliente := random(100);
		if(c.codigo_cliente <> 0) then begin
			c.dia := random(31)+ 1;
			c.mes := random(12) + 1;
			c.monto := random(20000) / (random(10) + 1);
		end;
	end;
	procedure InicializarVector (var v : Vmontos);
	var
		i : integer;
	begin
		for i := 1 to DimF do begin
			v[i] := 0;
		end;
	end;
	procedure AgregarVector (var v : Vmontos; c : Tcompra);
	begin
		v[c.mes] := v[c.mes] + c.monto;
	end;
	procedure InsertarArbol (var a : arbol ; dato : Tcompra);
	var
		nue : arbol;
	begin
		if (a = nil) then begin
			new(nue);
			nue^.dato.codigo_cliente := dato.codigo_cliente;
			InicializarVector(nue^.dato.Vmeses);
			AgregarVector(nue^.dato.Vmeses, dato);
			nue^.HI := nil;
			nue^.HD := nil;
			a := nue
		end
		else if (dato.codigo_cliente < a^.dato.codigo_cliente) then
			InsertarArbol(a^.HI, dato)
		else if (dato.codigo_cliente > a^.dato.codigo_cliente) then
			InsertarArbol(a^.HD, dato)
		else
			AgregarVector(a^.dato.Vmeses, dato);  
	end;
	procedure CargarArbol (var a : arbol);
	var 
		c : Tcompra;
	begin
		LeerCompra(c);
		while(c.codigo_cliente <> 0) do begin
			InsertarArbol(a, c);
			LeerCompra(c);
		end;
	end; 
	
	procedure ImprimirVector(v : Vmontos);
	var
	  i : integer;
	begin
	  for i := 1 to DimF do
		if (v[i] <> 0) then  
		  writeln('   Mes ', i, ': $', v[i]:0:2);
	end;

	procedure ImprimirArbol(a : arbol);
	begin
	  if (a <> nil) then begin
		ImprimirArbol(a^.HI);
		writeln('Cliente ', a^.dato.codigo_cliente);
		ImprimirVector(a^.dato.Vmeses);
		writeln('--------------------');
		ImprimirArbol(a^.HD);
	  end;
	end;
	//~ Modulo B Realizar un módulo que reciba la estructura generada en a) y un código de cliente, y retorne el mes con mayor gasto de dicho cliente.
	function MaximoGasto (v : Vmontos): integer;
	var
		max : real;
		mesMax, i :  integer;
	begin
		max := -1;
		for i := 1 to DimF do begin
			if(v[i] > max) then begin
				max := v[i];
				mesMax := i;
			end;
		end;
		MaximoGasto := mesMax;
	end;
	function MayorGastoCliente (a : arbol ; codCliente : integer): integer;
	begin
		
		if (a = nil) then 
			MayorGastoCliente := -1
		else if(a^.dato.codigo_cliente = codCliente) then 
			MayorGastoCliente := MaximoGasto(a^.dato.Vmeses)
		else if (a^.dato.codigo_cliente > codCliente) then
			MayorGastoCliente := MayorGastoCliente(a^.HI, codCliente)
		else
			MayorGastoCliente := MayorGastoCliente(a^.HD, codCliente);
	end;
	//~ Modulo c Realizar un módulo que reciba la estructura generada en a) y un número de mes, y retorne la cantidad de clientes que no gastaron nada en dicho mes.
	function TotalGasto(v : Vmontos): real;
	var
	  i : integer;
	  suma : real;
	begin
	  suma := 0;
	  for i := 1 to DimF do
		suma := suma + v[i];
	  
	  TotalGasto := suma;
	end;

	procedure ClienteMayorGasto(a : arbol; var codMax : integer; var gastoMax : real);
	var
	  total : real;
	begin
	  if (a <> nil) then begin
		ClienteMayorGasto(a^.HI, codMax, gastoMax);
		total := TotalGasto(a^.dato.Vmeses);
		if (total > gastoMax) then begin
		  gastoMax := total;
		  codMax := a^.dato.codigo_cliente;
		end;

		ClienteMayorGasto(a^.HD, codMax, gastoMax);
	  end;
	end;

	function CodigoClienteMayorGasto(a : arbol): integer;
	var
	  codMax : integer;
	  gastoMax : real;
	begin
	  codMax := -1;
	  gastoMax := -1;
	  ClienteMayorGasto(a, codMax, gastoMax);
	  CodigoClienteMayorGasto := codMax;
	end;
	
 //MODULO C BIEN HECHO
	function ClientesSinGastoMes(a: arbol; mes: integer): integer;
	begin
	  if (a = nil) then
		ClientesSinGastoMes := 0
	  else begin
		ClientesSinGastoMes := 0;
		if (a^.dato.Vmeses[mes] = 0) then
		  ClientesSinGastoMes := 1;
		ClientesSinGastoMes := ClientesSinGastoMes + ClientesSinGastoMes(a^.HI, mes) + ClientesSinGastoMes(a^.HD, mes);
	  end;
	end;
var
	a : arbol ; cod, MaxMes, mejorCliente, SinGasto, mes : integer; 
begin 
	randomize;
	a := nil;
	CargarArbol(a);
	writeln('--- Arbol de clientes cargado ---');
	ImprimirArbol(a);
	writeln;
	writeln;
	writeln('--- Ingrese un codigo de cliente: ---');
	readln(cod);
	MaxMes := MayorGastoCliente(a, cod);
	writeln;
	if(MaxMes <> -1) then
		writeln('El cliente ', cod, ' tuvo mas gastos en el mes ', MaxMes)
	else
		writeln('No existe cliente con el codigo ', cod);
	mejorCliente := CodigoClienteMayorGasto(a);
	writeln('El cliente con mayor gasto total en 2024 es: ', mejorCliente);
	writeln;
	writeln;
	writeln('--- Ingrese el numero de mes a consultar: ---');
	readln(mes);
	sinGasto := ClientesSinGastoMes(a, mes);
	writeln('Cantidad de clientes que no gastaron en el mes ', mes, ': ', sinGasto);
end.

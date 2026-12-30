program parcial;
const
  maxmes = 12;
  
type
  
  rango = 1..maxmes;
  
  compra = record
    cod : integer;
    dia : integer;
    mes : rango;
  end;
  
  
  
 
  arbol = ^nodo;
  nodo = record
    dato : compra;
    hi : arbol;
    hd : arbol;
  end;
  
   vector = array [rango] of arbol;
  
  procedure Leer(var c : compra);
  begin
    c.cod := random(200);
    if(c.cod <> 0) then begin
      c.dia := random(31) + 1;
      c.mes := random(12) + 1;
    end;
  end;
  
  procedure Inicializarv(var v : vector);
  var
    i : rango;
  begin
    for i := 1 to maxmes do
      v[i] := nil;
  end;
  
  
  
  procedure Agregaralarbol(var a : arbol ; c : compra);
  begin
    if(a = nil)then begin
      new(a);
      a^.dato := c;
      a^.hi := nil;
      a^.hd := nil;
    end
    else
      if(c.cod < a^.dato.cod)then
        AgregaralArbol(a^.hi,c)
       else
        Agregaralarbol(a^.hd,c);
  end;
    
   
    
  procedure CargarVector(var v : vector);
  var
    c : compra;
  begin
    leer(c);
    inicializarv(v);
    while(c.cod <> 0) do begin
      
      Agregaralarbol(v[c.mes],c);
      Leer(c);
    end;
  end;
  
  function Cantidad(a: arbol): integer;
  begin
  if (a = nil) then
    Cantidad := 0
  else
    Cantidad := 1 + Cantidad(a^.hi) + Cantidad(a^.hd);
  end;
  
  
  procedure IncisoB(v: vector; i: rango; var mesMaximo: rango; var cantMax: integer);
  var
  cant: integer;
  begin
   if i < maxmes then  begin
     cant := Cantidad(v[i]);
    if (cant > cantMax) then begin
      cantMax := cant;
      mesMaximo := i;
    end;
    IncisoB(v, i + 1, mesMaximo, cantMax);  // Recursión con el siguiente índice
  end;
  end;
  
  function IncisoC (a : arbol; cod : integer) : boolean;
  begin
    if (a = nil) then
      IncisoC := false 
    else
      if(cod = a^.dato.cod)then 
        IncisoC := true
       else
        if(cod < a^.dato.cod) then
          IncisoC(a^.hi,cod)
        else
          IncisoC(a^.hd,cod);
   end;
  
  
  
  
var
  v : vector;
  cantMax, cod: integer;
  mesMaximo, i: rango;
begin
  i := 1;
  CargarVector(v);
  cantMax:= 0;
  IncisoB(v,i,mesMaximo, cantMax);
  cod := 0;
  if IncisoC(v[i],cod) then 
   writeln('fue comprado')
   else 
     writeln('no fue comprado');
end.
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  

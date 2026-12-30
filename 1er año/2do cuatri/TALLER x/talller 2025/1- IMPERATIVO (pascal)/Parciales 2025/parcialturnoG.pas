program parcial;
type
  
  rango = 1..15;
  
  libro = record
    isbn : integer;
    codau : integer;
    codgen : rango;
   end;
   
   regLista = record
     isbn : integer;
     codgen : rango;
   end;
   
   Lista = ^nodo;
   nodo = record
     dato : regLista;
     sig : Lista;
   end;
   
   libro2 = record
     codau : integer;
     L : Lista;
   end;
   
   arbol = ^nodo2;
   nodo2 = record
     dato : libro2;
     hi : arbol;
     hd : arbol;
   end;
   
   regb = record
     codau : integer;
     cant : integer;
   end;
   
   Lista2 = ^nodo3;
   nodo3 = record
     dato : regb;
     sig : Lista2;
   end;
   
   
   procedure LeerLibro(var li : libro);
   begin
     readln(li.isbn);
     if(li.isbn <> 0)then begin
       li.codau := random(2000) + 1;
       li.codgen := random(15) + 1;
     end;
   
   end;
   
   
   procedure AgregarAdelante(var L : Lista; li : libro);
   var
     nue : Lista;
   begin
     new(nue);
     nue^.dato.isbn := li.isbn;
     nue^.dato.codgen := li.codgen;
     nue^.sig := L;
     L := nue;
   end;
   
   
   procedure Agregaralarbol(var a : arbol; li : libro);
   begin
     if(a = nil) then begin
       new(a);
       a^.dato.codau := li.codau;
       a^.dato.L := nil;
       AgregarAdelante(a^.dato.L,li);
       a^.hi := nil;
       a^.hd := nil;
     end
     else
      if(li.codau = a^.dato.codau)then
        AgregarAdelante(a^.dato.L, li)
      else
        if(li.codau < a^.dato.codau) then
          Agregaralarbol(a^.hi, li)
        else
          Agregaralarbol(a^.hd, li);
  end;
  
  
  
  procedure CargarArbol (var a : arbol);
  var
    li : libro;
  begin
    LeerLibro(li);
    while(li.isbn <> 0) do begin
      Agregaralarbol(a,li);
      LeerLibro(li);
    end;
  end;
  
  
  procedure AgregarAdelante2 (var L2 : Lista2; codau : integer; cant : integer);
  var
    nue : Lista2;
   begin
     new(nue);
     nue^.dato.codau := codau;
     nue^.dato.cant := cant;
     nue^.sig := L2;
     L2 := nue;
   end;
   
    function contarLibros(L: lista; genero: rango): integer;
    var
     cant: integer;
    begin
      cant := 0;
      while (L <> nil) do begin
        if (L^.dato.codgen = genero) then
          cant := cant + 1;
        L:= L^.sig;
      end;
    contarLibros := cant;
  end;
   
   
   procedure IncisoB (a : arbol; codau: integer; codgen : rango; var L2 : Lista2);
   var
    cant : integer;
   begin
     cant := 0;
     if(a <> nil) then begin
        cant := contarLibros(a^.dato.L,codgen);
        if(a^.dato.codau > codau) then
          AgregarAdelante2(L2,a^.dato.codau,cant)
        else
          IncisoB(a^.hi, codau, codgen, L2);
          IncisoB(a^.hd, codau, codgen, L2);
     end;  
   end;
  
   
  procedure IncisoC(L2 : Lista2; var cant, codau : integer);
  begin
   if(L2 <> nil) then begin
     if(L2^.dato.cant > cant) then begin
       cant := L2^.dato.cant;
       codau := L2^.dato.codau;
     end;
      IncisoC(L2^.sig,cant,codau);
   end;
  end;
  
  
  
  
var
  a : arbol;
  codau : integer;
  codgen : rango;
  L2 : Lista2;
  cant : integer;
begin
  randomize;
  a := nil;
  CargarArbol(a);
  L2 := nil;
  writeln('ingrese codigo de auto y codigo de genero:');
  readln(codau);
  readln(codgen);
  IncisoB(a,codau,codgen,L2);
  cant := -1;
  codau := -1;
  IncisoC(L2,cant,codau);
  writeln('El autor con mas libros del genero es: ', codau, ' con ', cant, ' libros.');
end.
  
  
  
  
  
  
  
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     
     

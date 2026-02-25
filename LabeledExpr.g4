grammar LabeledExpr;

// --- REGLAS SINTÁCTICAS ---
prog: stat+ ;

stat: expr (NEWLINE | EOF)        # printExpr
    | ID '=' expr (NEWLINE | EOF) # assign
    | NEWLINE                     # blank
    ;

expr: expr op=('*'|'/') expr      # MulDiv
    | expr op=('+'|'-') expr      # AddSub
    | INT                         # int
    | ID                          # id
    | '(' expr ')'                # parens
    ;

// --- REGLAS LÉXICAS ---
ID  : [a-zA-Z]+ ;      
INT : [0-9]+ ;         
NEWLINE:'\r'? '\n' ;     
WS  : [ \t]+ -> skip ; 

// Definimos nombres para los operadores para usarlos en el Visitor
MUL : '*' ;
DIV : '/' ;
ADD : '+' ;
SUB : '-' ;
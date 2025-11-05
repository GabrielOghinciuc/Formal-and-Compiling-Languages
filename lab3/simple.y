%{/***************************************************
Compilator pentru limbajul Simple
*****************************************************/
/*====================================================
        Biblioteci incluse si altfel de cod C
====================================================*/
#include <stdio.h>      /*Pentru operatiile de I/O  */
#include <stdlib.h>     /*Pentru malloc             */
#include <stringh>      /*Pentru strcmp             */
#define YYDEBUG 1       /*Pentru debugging          */
int errors;             /*Errors: contor de erori   */

int yylex();
int yyerror();
%}
%start program
%token LET INTEGER IN
%token SKIP IF THEN ELSE END WHILE DO READ WRITE FI
%token NUMBER
%token IDENTIFIER ASSGNOP
%left '-' '+'
%left '*' '/'
%right '^'
%%
program : LET declarations IN commands END
;
declarations: /*empty*/
| INTEGER id_seq IDENTIFIER ','
;
id_seq: /*empty*/
|id_seq IDENTIFIER ','
;
commands : SKIP
|READ
|WRITE
|IDENTIFIER ASSGNOP exp
|IF exp THEN commands ELSE commands FI
|WHILE exp DO commands END
;
exp : NUMBER
|IDENTIFIER
|exp '<' exp
|exp '=' exp
|exp '>' exp
|exp '+' exp
|exp '-' exp
|exp '*' exp
|exp '/' exp
|exp '^' exp
|'('exp')'
;
%%

/*Subrutine*/

int main(int argc, char * argv[])
{
    extern FILE *yyin;
    ++argv; --argc;
    yyin = fopen ( argv[0], "r");
    yydebug = 1;
    yyparse();
    return 0;
}

int yyerror (char *s) /*Apelata de yyparse() in caz de eroare. */
{
    printf("%s/n",s);
    return 0;
}

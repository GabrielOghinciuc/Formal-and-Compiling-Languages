%{
#include <stdlib.h>
#include <string.h>
#include <stdio.h>
#include "ST.h"
#include "SM.h"
#include "CG.h"

#define YYDEBUG 0

int errors = 0;

struct lbs
{
int for_goto;
int for_jmp_false;
};

struct lbs * newlblrec()
{
return (struct lbs *) malloc(sizeof(struct lbs));
}
void install(char *sym_name);
void context_check(char *sym_name);
int yylex(void);
void yyerror(char *s);

void install(char *sym_name)
{
    symrec *s;
    s = getsym(sym_name);
    if (s == 0)
        s = putsym(sym_name);
    else
    {
        errors++;
        printf("%s is already defined\n", sym_name);
    }
}

void context_check(char *sym_name)
{
    if (getsym(sym_name) == 0)
        printf("%s is an undeclared identifier\n", sym_name);
}
%}

%start program

%union {
    char *id;  /* pentru identificatori */
}

%token LET INTEGER IN
%token SKIP IF THEN ELSE END WHILE DO READ WRITE FI
%token ASSGNOP NUMBER
%token <id> IDENTIFIER

%left '-' '+'
%left '*' '/'
%right '^'

%%

program : LET declarations IN commands END ;

declarations
    : /* empty */
    | INTEGER id_seq IDENTIFIER '.' { install($3); }
    ;

id_seq
    : /* empty */
    | id_seq IDENTIFIER ',' { install($2); }
    ;

commands
    : /* empty */
    | commands command ';'
    ;

command
    : SKIP
    | READ IDENTIFIER               { context_check($2); }
    | WRITE exp
    | IDENTIFIER ASSGNOP exp        { context_check($1); }
    | IF exp THEN commands ELSE commands FI
    | WHILE exp DO commands END
    ;

exp
    : NUMBER
    | IDENTIFIER                   { context_check($1); }
    | exp '<' exp
    | exp '=' exp
    | exp '>' exp
    | exp '+' exp
    | exp '-' exp
    | exp '*' exp
    | exp '/' exp
    | exp '^' exp
    | '(' exp ')'
    ;

%%

int main(int argc, char *argv[])
{
    extern FILE *yyin;
    ++argv; --argc;
    yyin = fopen( argv[0], "r" );
    /*yydebug = 1;*/
    errors = 0;
    yyparse ();
    printf ( "Parse Completed\n" );
    if ( errors == 0 ){
    // print_code ();
     fetch_execute_cycle();
    };
    return 0;

}



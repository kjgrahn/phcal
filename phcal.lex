%{
    static const char rcsid[] =
"$Id: phcal.lex,v 1.2 1998-01-12 20:54:27 grahn Exp $";

#include <stddef.h>
#include <stdlib.h>
#include <stdio.h>


#define TOKEN_ERR (0)

#define TOKEN_LONG (1)
#define TOKEN_ULONG (2)

#define TOKEN_PLUS (3)
#define TOKEN_MINUS (4)
#define TOKEN_MUL (5)
#define TOKEN_DIV (6)
#define TOKEN_MOD (7)

#define TOKEN_NEG (8)

#define TOKEN_RSHIFT (9)
#define TOKEN_LSHIFT (10)
#define TOKEN_AND (11)
#define TOKEN_OR (12)
#define TOKEN_XOR (13)
#define TOKEN_NOT (14)

#define TOKEN_MAX_TOKEN (TOKEN_NOT)

typedef struct
{
    int type;
    union
    {
	long sval;
	long usval;
    } u;
} Token;

#define STACKSIZE (400)

static Token stack[STACKSIZE];
static int stacktop = 0;

static void stackprint(void);

%}

%%

0x[0-9a-f]+ |
\$[0-9a-f]+ {

    stack[stacktop].type = TOKEN_ULONG;

    if(yytext[0]=='$')
    {
	stack[stacktop].u.usval =
	    strtoul(yytext+1, NULL, 16);
    }
    else /* "0x" */
    {
	stack[stacktop].u.usval =
	    strtoul(yytext+2, NULL, 16);
    }	

    stacktop++;
}

[0-9]+ {

    stack[stacktop].type = TOKEN_ULONG;

    stack[stacktop].u.usval =
	strtoul(yytext, NULL, 10);

    stacktop++;
}


c  {
    
    stacktop = 0;
}

\n {

    stackprint();
}

.	;

%%


/**********************************************************************
 *
 *
 *
 **********************************************************************
 */
int main(int argc, char ** argv)
{
    yylex();

    return(0);
}


/**********************************************************************
 *
 *
 *
 **********************************************************************
 */
static void stackprint(void)
{
    int i;
    
    for(i=0; i<stacktop; i++)
    {
	switch(stack[i].type)
	{
	case TOKEN_ERR:
	    printf("%3d: %s\n", i, "error");
	    break;
	case TOKEN_LONG:
	    printf("%3d: %s\n", i, "not implemented");
	    break;
	case TOKEN_ULONG:
	    printf("%3d: $%08lx %10lu\n",
		   i,
		   stack[i].u.sval,
		   stack[i].u.sval);
	    break;
	case TOKEN_PLUS:
	case TOKEN_MINUS:
	case TOKEN_MUL:
	case TOKEN_DIV:
	case TOKEN_MOD:
	case TOKEN_NEG:
	case TOKEN_RSHIFT:
	case TOKEN_LSHIFT:
	case TOKEN_AND:
	case TOKEN_OR:
	case TOKEN_XOR:
	case TOKEN_NOT:
	    printf("%d: %s\n", i, "error - operator");
	    break;
	}
    }
}

%{
    static const char rcsid[] =
"$Id: phcal.lex,v 1.3 1998-01-13 21:15:40 grahn Exp $";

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
#define TOKEN_INV (14)

#define TOKEN_MAX_TOKEN (TOKEN_NOT)

typedef struct
{
    int type;
    union
    {
	long sval;
	unsigned long usval;
    } u;
} Token;

#define T_TYPE(n)  (stack[(n)].type)
#define T_SVAL(n)  (stack[(n)].u.sval)
#define T_USVAL(n) (stack[(n)].u.usval)

#define STACKSIZE (400)

static Token stack[STACKSIZE];
static int stacktop = 0;
static unsigned long tmp;

static void stackprint(void);

%}

%%

0x[0-9a-f]+ |
\$[0-9a-f]+ {

    stack[stacktop].type = TOKEN_ULONG;

    if(yytext[0]=='$')
    {
	T_USVAL(stacktop) = strtoul(yytext+1, NULL, 16);
    }
    else /* "0x" */
    {
	T_USVAL(stacktop) = strtoul(yytext+2, NULL, 16);
    }	

    stacktop++;
}

[0-9]+ {

    T_TYPE(stacktop) = TOKEN_ULONG;
    T_USVAL(stacktop) = strtoul(yytext, NULL, 10);

    stacktop++;
}

\+ {

    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) + T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\- {

    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) - T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\* {

    if(stacktop>=2)
    {
	tmp = T_USVAL(stacktop-2) * T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\/ {

    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) / T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\% {

    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) % T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

~ {

    if(stacktop>=1)
    {
	T_SVAL(stacktop-1) = -T_SVAL(stacktop-1);
    }
}

\> {
    
    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) >> T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\< {
    
    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) << T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

& {
    
    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) & T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\| {
    
    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) | T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

\^ {
    
    if(stacktop>=2 && T_USVAL(stacktop-1)!=0)
    {
	tmp = T_USVAL(stacktop-2) ^ T_USVAL(stacktop-1);
	T_USVAL(stacktop-2) = tmp;
	stacktop--;
    }
}

! {

    if(stacktop>=1)
    {
	T_USVAL(stacktop-1) = ~T_USVAL(stacktop-1);
    }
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
	    if(stack[i].u.sval<0)
	    {
		printf("%2d: $%08lx %10lu  -$%08lx %ld\n",
		       i,
		       stack[i].u.usval,
		       stack[i].u.usval,
		       -stack[i].u.sval,
		       stack[i].u.sval
		       );
	    }
	    else
	    {
		printf("%2d: $%08lx %10lu\n",
		       i,
		       stack[i].u.usval,
		       stack[i].u.usval);
	    }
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
	case TOKEN_INV:
	    printf("%d: %s\n", i, "error - operator");
	    break;
	}
    }
}

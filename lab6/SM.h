#include <stdio.h>
#include <math.h>

/* OPERATIONS: Internal Representation */
enum code_ops {
    HALT, STORE, JMP_FALSE, GOTO,
    DATA, LD_INT, LD_VAR,
    READ_INT, WRITE_INT,
    LT, EQ, GT, ADD, SUB, MULT, DIV, PWR
};

/* OPERATIONS: External Representation */
char *op_name[] = {
    "halt", "store", "jmp_false", "goto",
    "data", "ld_int", "ld_var",
    "in_int", "out_int",
    "lt", "eq", "gt", "add", "sub", "mult", "div", "pwr"
};

struct instruction {
    enum code_ops op;
    int arg;
};

/* Variabile globale necesare */
struct instruction code[1000];  // programul de instrucțiuni
int pc = 0;                     // program counter
int top = -1;                   // top of stack
int ar = 0;                     // activation record pointer
int stack[1000];               // stiva
struct instruction ir;         // instruction register

void fetch_execute_cycle() {
    do {
        /* Fetch */
        ir = code[pc++];

        /* Execute */
        switch (ir.op) {
            case HALT:
                printf("halt\n");
                break;

            case READ_INT:
                printf("Input: ");
                scanf("%d", &stack[ar + ir.arg]);
                break;

            case WRITE_INT:
                printf("Output: %d\n", stack[top--]);
                break;

            case STORE:
                stack[ir.arg] = stack[top--];
                break;

            case JMP_FALSE:
                if (stack[top--] == 0)
                    pc = ir.arg;
                break;

            case GOTO:
                pc = ir.arg;
                break;

            case DATA:
                top = top + ir.arg;
                break;

            case LD_INT:
                stack[++top] = ir.arg;
                break;

            case LD_VAR:
                stack[++top] = stack[ar + ir.arg];
                break;

            case LT:
                stack[top - 1] = (stack[top - 1] < stack[top]) ? 1 : 0;
                top--;
                break;

            case EQ:
                stack[top - 1] = (stack[top - 1] == stack[top]) ? 1 : 0;
                top--;
                break;

            case GT:
                stack[top - 1] = (stack[top - 1] > stack[top]) ? 1 : 0;
                top--;
                break;

            case ADD:
                stack[top - 1] += stack[top];
                top--;
                break;

            case SUB:
                stack[top - 1] -= stack[top];
                top--;
                break;

            case MULT:
                stack[top - 1] *= stack[top];
                top--;
                break;

            case DIV:
                stack[top - 1] /= stack[top];
                top--;
                break;

            case PWR:
                stack[top - 1] = (int)pow(stack[top - 1], stack[top]);
                top--;
                break;

            default:
                printf("Internal Error: Unknown instruction\n");
                break;
        }
    } while (ir.op != HALT);
}

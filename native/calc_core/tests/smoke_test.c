#include "supercalc_core.h"

/* Keep tests active for Release builds as well. */
#ifdef NDEBUG
#undef NDEBUG
#endif
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <string.h>
#include <limits.h>
#include <stdlib.h>

/* Legacy APIs remain part of the shared library used by JNI and ctypes. */
extern int custom_func_define(const char*, const char*);
extern int custom_func_delete(const char*);
extern void custom_func_clear(void);
extern long long base_to_long(const char*, int);
extern const char* get_last_error(void);
extern int conv_1d(const double*, int, const double*, int, double*, int);
typedef struct SparseMatrix SparseMatrix;
extern SparseMatrix* sparse_from_triplets(int, int, const int*, const int*, const double*, int);
extern int sparse_to_dense(const SparseMatrix*, double*, int);
extern int sparse_spmv(const SparseMatrix*, const double*, double*, int);
extern int sparse_solve_cg(const SparseMatrix*, const double*, double*, int, double, double*, int);
extern void sparse_matrix_free(SparseMatrix*);

int main(void) {
    assert(sc_abi_version() == SC_ABI_VERSION);
    sc_context_t* context = sc_context_create();
    assert(context != NULL);

    double result = 0.0;
    assert(sc_evaluate(context, "x^2 + 1", 3.0, 0.0, &result) == SC_OK);
    assert(fabs(result - 10.0) < 1e-12);
    assert(sc_evaluate(context, "2x + 2(x + 1)", 3.0, 0.0, &result) == SC_OK);
    assert(fabs(result - 14.0) < 1e-12);
    assert(sc_evaluate(context, "x + y", 2.0, 3.0, &result) == SC_OK);
    assert(fabs(result - 5.0) < 1e-12);
    assert(sc_evaluate(context, "Sin(PI / 2)", 0.0, 0.0, &result) == SC_OK);
    assert(fabs(result - 1.0) < 1e-12);
    assert(sc_evaluate(context, "cbrt(-8)", 0.0, 0.0, &result) == SC_OK);
    assert(fabs(result + 2.0) < 1e-12);
    assert(sc_evaluate(context, "1 / 1e-20", 0.0, 0.0, &result) == SC_OK);
    assert(fabs(result - 1e20) / 1e20 < 1e-12);

    double xs[] = {0.0, 1.0, 2.0};
    double values[] = {0.0, 0.0, 0.0};
    assert(sc_evaluate_array(context, "x^2", xs, 3, values) == SC_OK);
    assert(fabs(values[2] - 4.0) < 1e-12);
    assert(sc_evaluate_array(context, "unknown(x)", xs, 3, values) == SC_CALCULATION_ERROR);

    double discontinuity_xs[] = {-1.0, 0.0, 1.0};
    double discontinuity_values[] = {0.0, 0.0, 0.0};
    assert(sc_evaluate_array(context, "1/x", discontinuity_xs, 3, discontinuity_values) == SC_OK);
    assert(isfinite(discontinuity_values[0]));
    assert(!isfinite(discontinuity_values[1]));
    assert(isfinite(discontinuity_values[2]));

    assert(sc_evaluate(context, "1/0", 0.0, 0.0, &result) != SC_OK);
    assert(sc_last_error(context) != NULL);
    assert(sc_evaluate(context, "x", NAN, 0.0, &result) == SC_INVALID_ARGUMENT);
    assert(sc_derivative(context, "x^2", 3.0, NAN, &result) == SC_INVALID_ARGUMENT);

    assert(sc_derivative(context, "x^2", 3.0, 1e-6, &result) == SC_OK);
    assert(fabs(result - 6.0) < 1e-5);
    assert(sc_integrate(context, "x^2", 0.0, 1.0, 1e-8, &result) == SC_OK);
    assert(fabs(result - (1.0 / 3.0)) < 1e-7);
    assert(sc_solve(context, "x^2 - 2", 1.0, -2.0, 2.0, 1e-10, 100, &result) == SC_OK);
    assert(fabs(result - sqrt(2.0)) < 1e-8);

    /* Folded operands may surround, but never replace, live variables. */
    assert(sc_evaluate(context, "sin(pi/2)+x*sqrt(4)+3^2-y", 3, 1, &result) == SC_OK);
    assert(fabs(result - 15) < 1e-12);
    assert(sc_evaluate(context, "sin(pi/2)+x*sqrt(4)+3^2-y", -2, 1, &result) == SC_OK);
    assert(fabs(result - 5) < 1e-12);
    assert(sc_evaluate(context, "tan(pi/2)", 0, 0, &result) == SC_CALCULATION_ERROR);
    assert(sc_evaluate(context, "sqrt(-1)^0", 0, 0, &result) == SC_CALCULATION_ERROR);
    assert(sc_evaluate(context, "(1e308*2)^0", 0, 0, &result) == SC_CALCULATION_ERROR);
    assert(sc_evaluate(context, "7/(2-2)+x", 3, 0, &result) == SC_CALCULATION_ERROR);
    assert(strstr(sc_last_error(context), "Division by zero") != NULL);
    assert(sc_evaluate(context, "x*x+2^3", 2, 0, &result) == SC_OK && result == 12);
    assert(sc_last_error(context)[0] == '\0');

    double ode_x[101] = {0.0};
    double ode_y[101] = {0.0};
    int32_t ode_count = 0;
    assert(sc_ode_rk4(context, "y", 0.0, 1.0, 1.0, 100,
                      ode_x, ode_y, 101, &ode_count) == SC_OK);
    assert(ode_count == 101);
    assert(fabs(ode_y[100] - exp(1.0)) < 1e-5);

    /* Parser correctness: precedence, arity, literal boundaries, and invalid
       intermediate results cannot be hidden by later arithmetic. */
    const char* invalid[] = {"1+", "1+*2", "1..2", "1 2", "sin()", "sin(1,2)",
                             "1,2+", "(1+2", "1+(2*)", "pow(1,2)",
                             "(1/0)^0", "1e309"};
    for (size_t i = 0; i < sizeof(invalid) / sizeof(invalid[0]); ++i) {
        assert(sc_evaluate(context, invalid[i], 0, 0, &result) == SC_CALCULATION_ERROR);
        assert(sc_last_error(context)[0] != '\0');
    }
    assert(sc_evaluate_array(context, "1+", xs, 3, values) == SC_CALCULATION_ERROR);
    assert(sc_evaluate(context, "-2^2", 0, 0, &result) == SC_OK && result == -4);
    assert(sc_evaluate(context, "2^-3^2", 0, 0, &result) == SC_OK && result == 1.0 / 512);
    assert(sc_evaluate(context, "2^-3*4", 0, 0, &result) == SC_OK && result == .5);
    assert(sc_evaluate(context, "2^3^2", 0, 0, &result) == SC_OK && result == 512);
    assert(sc_evaluate(context, "3!^2", 0, 0, &result) == SC_OK && result == 36);
    assert(sc_evaluate(context, "2pi", 0, 0, &result) == SC_OK);
    assert(sc_evaluate(context, "(-8)^(1/3)", 0, 0, &result) == SC_OK && fabs(result + 2) < 1e-12);
    assert(sc_last_error(context)[0] == '\0');

    sc_context_t* second_context = sc_context_create();
    assert(second_context != NULL);
    assert(sc_evaluate(context, "1/0", 0, 0, &result) == SC_CALCULATION_ERROR);
    assert(sc_evaluate(second_context, "x", 2, 0, &result) == SC_OK);
    assert(sc_last_error(context)[0] != '\0');
    assert(sc_last_error(second_context)[0] == '\0');
    assert(sc_evaluate(context, "x", NAN, 0, &result) == SC_INVALID_ARGUMENT);
    assert(strstr(sc_last_error(context), "argument") != NULL);
    sc_context_destroy(second_context);

    assert(sc_solve_bisection(context, "x^2-2", 0, 2, 1e-12, 1, &result) == SC_CALCULATION_ERROR);
    assert(sc_solve_bisection(context, "1/(x-0.1)", -1, 1, 1e-12, 100, &result) == SC_CALCULATION_ERROR);
    assert(sc_solve(context, "x^2-2", 0, -2, 2, 1e-10, 100, &result) == SC_OK);
    assert(fabs(result * result - 2) < 1e-10);
    assert(sc_solve(context, "x^2+1", 0, -2, 2, 1e-12, 100, &result) == SC_CALCULATION_ERROR);
    assert(sc_integrate(context, "x^2", 1, 0, 1e-8, &result) == SC_OK);
    assert(fabs(result + 1.0 / 3.0) < 1e-8);
    assert(sc_integrate(context, "x+", 0, 0, 1e-8, &result) == SC_CALCULATION_ERROR);
    assert(sc_ode_rk4(context, "y", 0, 1, 1, 100, ode_x, ode_y, 1, &ode_count) == SC_BUFFER_TOO_SMALL);
    assert(ode_count == 0);
    assert(sc_ode_rk4(context, "1e308", 0, 1, 1, 1, ode_x, ode_y, 101, &ode_count) == SC_CALCULATION_ERROR);

    assert(custom_func_define("f", "f(x)"));
    assert(sc_evaluate(context, "f(1)", 0, 0, &result) == SC_CALCULATION_ERROR);
    assert(custom_func_define("f", "g(x)") && custom_func_define("g", "f(x)"));
    assert(sc_evaluate(context, "f(1)", 0, 0, &result) == SC_CALCULATION_ERROR);
    assert(custom_func_define("f", "x+1"));
    assert(sc_evaluate(context, "f(1)", 0, 0, &result) == SC_OK && result == 2);
    for (int i = 0; i < 100; ++i) {
        assert(custom_func_delete("f"));
        assert(custom_func_define("f", "x+1"));
    }
    custom_func_clear();

    assert(base_to_long("-9223372036854775808", 10) == LLONG_MIN && !get_last_error()[0]);
    assert(base_to_long(" 0xFF ", 16) == 255 && !get_last_error()[0]);
    (void)base_to_long("123 xyz", 10);
    assert(get_last_error()[0]);
    (void)base_to_long("0x", 16);
    assert(get_last_error()[0]);
    (void)base_to_long("9223372036854775808", 10);
    assert(get_last_error()[0]);

    int rows[] = {2, 0, 0, 1, 0};
    int cols[] = {1, 1, 0, 0, 1};
    double entries[] = {4, 2, 1, 3, -2};
    SparseMatrix* matrix = sparse_from_triplets(3, 2, rows, cols, entries, 5);
    assert(matrix);
    double dense[6], vector[] = {2, 3}, product[3];
    assert(sparse_to_dense(matrix, dense, 5) == -1);
    assert(sparse_to_dense(matrix, dense, 6) == 0);
    assert(dense[0] == 1 && dense[1] == 0 && dense[2] == 3 && dense[5] == 4);
    assert(sparse_spmv(matrix, vector, product, 2) == 0);
    assert(product[0] == 2 && product[1] == 6 && product[2] == 12);
    sparse_matrix_free(matrix);
    int r[] = {0, 1}, c[] = {0, 1};
    double diagonal[] = {-1, -1}, rhs[] = {1, 1}, solution[2];
    matrix = sparse_from_triplets(2, 2, r, c, diagonal, 2);
    assert(matrix && sparse_solve_cg(matrix, rhs, NULL, 10, 1e-10, solution, 2) < 0);
    sparse_matrix_free(matrix);
    double input[] = {1, 2, 3}, kernel[] = {4, 5}, convolution[4];
    assert(conv_1d(input, 3, kernel, 2, convolution, 4) == 4);
    assert(convolution[0] == 4 && convolution[1] == 13 &&
           convolution[2] == 22 && convolution[3] == 15);

    sc_context_destroy(context);
    puts("supercalc_core smoke test passed");
    return 0;
}

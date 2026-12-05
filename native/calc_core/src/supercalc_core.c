#include "supercalc_core.h"

#include <math.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

/* Transitional declarations from the legacy implementation. The wrapper is
 * intentionally additive: existing Python and Android entry points remain
 * available until their parity tests pass against this ABI. */
extern const char* get_last_error(void);
extern double evaluate(const char* expression, double x);
extern double evaluate_xy(const char* expression, double x, double y);
extern void evaluate_array(const char* expression, const double* xs, double* out, int n);
extern void evaluate_xy_array(const char* expression, const double* xs, const double* ys,
                              double* out, int n);
extern int validate_expression(const char* expression);
extern double derivative(const char* expression, double x, double h);
extern double derivative2(const char* expression, double x, double h);
extern double integrate_adaptive(const char* expression, double a, double b, double tol);
extern double solve_bisection(const char* expression, double a, double b,
                              double tol, int max_iter);
extern double solve_equation(const char* expression, double guess, double xmin, double xmax,
                             double tol, int max_iter);
extern int ode_solve_rk4(const char* expression, double x0, double y0, double x_end,
                         int n_steps, double* out_x, double* out_y, int max_out);

struct sc_context {
    uint32_t magic;
    char error[256];
};

static int valid_context(const sc_context_t* context) {
    return context != NULL && context->magic == 0x53434F52u;
}

static int valid_text(const char* expression) {
    return expression != NULL && expression[0] != '\0';
}

static int finite_value(double value) {
    return isfinite(value) ? 1 : 0;
}

static int32_t finish(sc_context_t* context, int32_t status, const char* message) {
    if (valid_context(context)) {
        if (status == SC_OK) {
            context->error[0] = '\0';
        } else {
            if (message == NULL || message[0] == '\0') {
                message = get_last_error();
            }
            if (message == NULL || message[0] == '\0') {
                message = "Native calculation failed.";
            }
            snprintf(context->error, sizeof(context->error), "%s", message);
        }
    }
    return status;
}

static int32_t invalid_argument(sc_context_t* context) {
    return finish(context, SC_INVALID_ARGUMENT, "Invalid calculation argument.");
}

static int32_t status_from_result(sc_context_t* context, double value) {
    return finish(context, isfinite(value) ? SC_OK : SC_CALCULATION_ERROR, NULL);
}

SC_API int32_t sc_abi_version(void) {
    return SC_ABI_VERSION;
}

SC_API sc_context_t* sc_context_create(void) {
    sc_context_t* context = (sc_context_t*)calloc(1, sizeof(sc_context_t));
    if (context != NULL) context->magic = 0x53434F52u;
    return context;
}

SC_API void sc_context_destroy(sc_context_t* context) {
    if (valid_context(context)) {
        context->magic = 0;
        free(context);
    }
}

SC_API const char* sc_last_error(const sc_context_t* context) {
    return valid_context(context) ? context->error : "Invalid calculation context.";
}

SC_API int32_t sc_evaluate(
    sc_context_t* context,
    const char* expression,
    double x,
    double y,
    double* result) {
    if (!valid_context(context) || !valid_text(expression) || result == NULL ||
        !finite_value(x) || !finite_value(y)) {
        return invalid_argument(context);
    }
    const double value = evaluate_xy(expression, x, y);
    *result = value;
    return status_from_result(context, value);
}

SC_API int32_t sc_evaluate_array(
    sc_context_t* context,
    const char* expression,
    const double* xs,
    int32_t count,
    double* results) {
    if (!valid_context(context) || !valid_text(expression) || xs == NULL || results == NULL || count < 0) {
        return invalid_argument(context);
    }
    if (count == 0) return finish(context, SC_OK, NULL);
    if (!validate_expression(expression)) return finish(context, SC_CALCULATION_ERROR, NULL);
    /* Non-finite samples are valid plot discontinuities. The caller maps them
     * to gaps instead of failing the complete array operation. */
    evaluate_array(expression, xs, results, count);
    return finish(context, SC_OK, NULL);
}

SC_API int32_t sc_evaluate_array_xy(
    sc_context_t* context,
    const char* expression,
    const double* xs,
    const double* ys,
    int32_t count,
    double* results) {
    if (!valid_context(context) || !valid_text(expression) || xs == NULL ||
        ys == NULL || results == NULL || count < 0) {
        return invalid_argument(context);
    }
    if (count == 0) return finish(context, SC_OK, NULL);
    if (!validate_expression(expression)) return finish(context, SC_CALCULATION_ERROR, NULL);
    evaluate_xy_array(expression, xs, ys, results, count);
    return finish(context, SC_OK, NULL);
}

SC_API int32_t sc_derivative(
    sc_context_t* context,
    const char* expression,
    double x,
    double step,
    double* result) {
    if (!valid_context(context) || !valid_text(expression) || result == NULL ||
        !finite_value(x) || !finite_value(step) || step == 0.0) {
        return invalid_argument(context);
    }
    const double value = derivative(expression, x, step);
    *result = value;
    return status_from_result(context, value);
}

SC_API int32_t sc_derivative2(
    sc_context_t* context,
    const char* expression,
    double x,
    double step,
    double* result) {
    if (!valid_context(context) || !valid_text(expression) || result == NULL ||
        !finite_value(x) || !finite_value(step) || step == 0.0) {
        return invalid_argument(context);
    }
    const double value = derivative2(expression, x, step);
    *result = value;
    return status_from_result(context, value);
}

SC_API int32_t sc_integrate(
    sc_context_t* context,
    const char* expression,
    double a,
    double b,
    double tolerance,
    double* result) {
    if (!valid_context(context) || !valid_text(expression) || result == NULL ||
        !finite_value(a) || !finite_value(b) || !finite_value(tolerance) ||
        tolerance <= 0.0) {
        return invalid_argument(context);
    }
    const double value = integrate_adaptive(expression, a, b, tolerance);
    *result = value;
    return status_from_result(context, value);
}

SC_API int32_t sc_solve_bisection(
    sc_context_t* context,
    const char* expression,
    double a,
    double b,
    double tolerance,
    int32_t max_iterations,
    double* result) {
    if (!valid_context(context) || !valid_text(expression) || result == NULL ||
        !finite_value(a) || !finite_value(b) || !finite_value(tolerance) ||
        tolerance <= 0.0 || max_iterations <= 0 || a >= b) {
        return invalid_argument(context);
    }
    const double value = solve_bisection(expression, a, b, tolerance, max_iterations);
    *result = value;
    return status_from_result(context, value);
}

SC_API int32_t sc_solve(
    sc_context_t* context,
    const char* expression,
    double guess,
    double xmin,
    double xmax,
    double tolerance,
    int32_t max_iterations,
    double* result) {
    if (!valid_context(context) || !valid_text(expression) || result == NULL ||
        !finite_value(guess) || !finite_value(xmin) || !finite_value(xmax) ||
        !finite_value(tolerance) || tolerance <= 0.0 ||
        max_iterations <= 0 || xmin >= xmax) {
        return invalid_argument(context);
    }
    const double value = solve_equation(
        expression, guess, xmin, xmax, tolerance, max_iterations);
    *result = value;
    return status_from_result(context, value);
}

SC_API int32_t sc_ode_rk4(
    sc_context_t* context,
    const char* expression,
    double x0,
    double y0,
    double x_end,
    int32_t steps,
    double* out_x,
    double* out_y,
    int32_t max_out,
    int32_t* out_count) {
    if (out_count != NULL) *out_count = 0;
    if (!valid_context(context) || !valid_text(expression) || out_x == NULL ||
        out_y == NULL || out_count == NULL || !finite_value(x0) ||
        !finite_value(y0) || !finite_value(x_end) || steps < 1 ||
        steps > 10000000) {
        return invalid_argument(context);
    }
    if (max_out < steps + 1) {
        return finish(context, SC_BUFFER_TOO_SMALL, "ODE output buffer too small.");
    }
    const int count = ode_solve_rk4(
        expression, x0, y0, x_end, steps, out_x, out_y, max_out);
    if (count < 0) {
        *out_count = 0;
        return finish(context, SC_CALCULATION_ERROR, NULL);
    }
    *out_count = count;
    return finish(context, SC_OK, NULL);
}

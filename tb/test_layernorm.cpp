#include <cmath>
#include <iostream>

void layernorm(
    const float input[64],
    const float gamma[64],
    const float beta[64],
    float output[64]
);

int main() {
    const int N = 64;
    const double EPSILON = 1e-5;

    float input[N];
    float gamma[N];
    float beta[N];
    float output[N];

    for (int test = 0; test < 3; ++test) {
        for (int i = 0; i < N; ++i) {
            if (test == 0) {
                input[i] = float(i - 32) * 0.125f;
            } else if (test == 1) {
                input[i] = 3.0f;
            } else {
                input[i] = (i % 2 == 0) ? -2.0f : 2.0f;
            }

            gamma[i] = 0.5f + float(i % 7) * 0.1f;
            beta[i] = float(i % 5 - 2) * 0.05f;
            output[i] = 0.0f;
        }

        double mean = 0.0;
        for (int i = 0; i < N; ++i) {
            mean += double(input[i]);
        }
        mean /= N;

        double variance = 0.0;
        for (int i = 0; i < N; ++i) {
            const double difference = double(input[i]) - mean;
            variance += difference * difference;
        }
        variance /= N;

        const double inverse_std =
            1.0 / std::sqrt(variance + EPSILON);

        layernorm(input, gamma, beta, output);

        for (int i = 0; i < N; ++i) {
            const double expected =
                (double(input[i]) - mean) * inverse_std *
                double(gamma[i]) + double(beta[i]);

            const double tolerance =
                1e-3 + 1e-3 * std::fabs(expected);

            if (!std::isfinite(double(output[i])) ||
                std::fabs(double(output[i]) - expected) > tolerance) {
                std::cerr
                    << "FAIL: test=" << test
                    << ", index=" << i
                    << ", expected=" << expected
                    << ", actual=" << output[i]
                    << "\n";
                return 1;
            }
        }

        std::cout << "PASS: test " << test << "\n";
    }

    std::cout << "All LayerNorm tests passed.\n";
    return 0;
}
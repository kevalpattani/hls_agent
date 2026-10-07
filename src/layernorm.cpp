#include <cmath>
#define VECTOR_LEN 128
#define EPSILON 1e-5f

void layernorm(const float in[VECTOR_LEN], float out[VECTOR_LEN], float gamma, float beta) {
    float mean = 0.0f;
    for (int i = 0; i < VECTOR_LEN; i++) {
        mean += in[i];
    }
    mean = mean / VECTOR_LEN;

    float var = 0.0f;
    for (int i = 0; i < VECTOR_LEN; i++) {
        float diff = in[i] - mean;
        var += diff * diff;
    }
    var = var / VECTOR_LEN;

    for (int i = 0; i < VECTOR_LEN; i++) {
        out[i] = ((in[i] - mean) / sqrt(var + EPSILON)) * gamma + beta;
    }
}

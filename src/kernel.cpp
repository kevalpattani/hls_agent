#include <hls_math.h>

void layernorm(
    const float input[64],
    const float gamma[64],
    const float beta[64],
    float output[64]
) {
#pragma HLS INTERFACE ap_memory port=input
#pragma HLS INTERFACE ap_memory port=gamma
#pragma HLS INTERFACE ap_memory port=beta
#pragma HLS INTERFACE ap_memory port=output
#pragma HLS INTERFACE ap_ctrl_hs port=return

    const int N = 64;
    const float EPSILON = 1e-5f;

    float sum = 0.0f;

SUM_LOOP:
    for (int i = 0; i < N; ++i) {
        sum += input[i];
    }

    const float mean = sum / float(N);

    float squared_sum = 0.0f;

VARIANCE_LOOP:
    for (int i = 0; i < N; ++i) {
        const float difference = input[i] - mean;
        squared_sum += difference * difference;
    }

    const float variance = squared_sum / float(N);
    const float inverse_std = 1.0f / hls::sqrtf(variance + EPSILON);

NORMALIZE_LOOP:
    for (int i = 0; i < N; ++i) {
        output[i] =
            (input[i] - mean) * inverse_std * gamma[i] + beta[i];
    }
}
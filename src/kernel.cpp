#include "kernel.h"
#include <hls_math.h>
#include <hls_stream.h>

#define EPSILON 1e-5f

void load_input(const float in[VECTOR_LEN], float local_in[VECTOR_LEN]) {
    for(int i = 0; i < VECTOR_LEN; i++) {
        #pragma HLS pipeline II=1
        local_in[i] = in[i];
    }
}

void compute_stats(float local_in[VECTOR_LEN], float &mean, float &var) {
    #pragma HLS array_partition variable=local_in complete
    float sum = 0.0f;
    float sum_sq = 0.0f;
    
    for (int i = 0; i < VECTOR_LEN; i++) {
        #pragma HLS pipeline II=1
        float val = local_in[i];
        sum += val;
        sum_sq += val * val;
    }
    mean = sum / VECTOR_LEN;
    var = (sum_sq / VECTOR_LEN) - (mean * mean);
}

void normalize_and_store(float local_in[VECTOR_LEN], float out[VECTOR_LEN], float mean, float var) {
    #pragma HLS array_partition variable=local_in complete
    float inv_std = 1.0f / hls::sqrt(var + EPSILON);
    for (int i = 0; i < VECTOR_LEN; i++) {
        #pragma HLS pipeline II=1
        out[i] = (local_in[i] - mean) * inv_std;
    }
}

void softmax(const float in[VECTOR_LEN], float out[VECTOR_LEN]) {
    #pragma HLS interface m_axi port=in offset=slave bundle=gmem0
    #pragma HLS interface m_axi port=out offset=slave bundle=gmem0
    #pragma HLS interface s_axilite port=return

    float local_in[VECTOR_LEN];
    #pragma HLS array_partition variable=local_in complete
    
    float mean, var;

    #pragma HLS dataflow
    load_input(in, local_in);
    compute_stats(local_in, mean, var);
    normalize_and_store(local_in, out, mean, var);
}
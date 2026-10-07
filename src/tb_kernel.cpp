#include "kernel.h"
#include <iostream>
#include <cmath>
#include <cstdlib>

// CPU reference implementation
void softmax_cpu(const float in[VECTOR_LEN], float out[VECTOR_LEN]) {
    float max_val = in[0];
    for (int i = 1; i < VECTOR_LEN; i++) {
        if (in[i] > max_val) {
            max_val = in[i];
        }
    }
    
    float sum_exp = 0.0f;
    float exp_vals[VECTOR_LEN];
    for (int i = 0; i < VECTOR_LEN; i++) {
        exp_vals[i] = std::exp(in[i] - max_val);
        sum_exp += exp_vals[i];
    }
    
    for (int i = 0; i < VECTOR_LEN; i++) {
        out[i] = exp_vals[i] / sum_exp;
    }
}

int main() {
    float in[VECTOR_LEN];
    float out_hw[VECTOR_LEN];
    float out_cpu[VECTOR_LEN];

    // Generate deterministic input data (ramp)
    for (int i = 0; i < VECTOR_LEN; i++) {
        in[i] = (float)(i % 10) / 10.0f;
    }

    // Run Hardware (HLS) function
    softmax(in, out_hw);

    // Run CPU reference function
    softmax_cpu(in, out_cpu);

    // Compare results
    int errors = 0;
    const float epsilon = 1e-4;
    for (int i = 0; i < VECTOR_LEN; i++) {
        if (std::abs(out_hw[i] - out_cpu[i]) > epsilon) {
            std::cout << "Mismatch at index " << i 
                      << ": HW=" << out_hw[i] 
                      << ", CPU=" << out_cpu[i] << std::endl;
            errors++;
        }
    }

    if (errors == 0) {
        std::cout << "Test PASSED! No errors." << std::endl;
        return 0;
    } else {
        std::cout << "Test FAILED! " << errors << " errors found." << std::endl;
        return 1;
    }
}

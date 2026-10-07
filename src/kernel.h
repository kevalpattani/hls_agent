#ifndef KERNEL_H
#define KERNEL_H

#define VECTOR_LEN 128

// Kept as 'softmax' to prevent your run_hls.tcl script from breaking
void softmax(const float in[VECTOR_LEN], float out[VECTOR_LEN]);

#endif
#define NUM_ROWS 128
#define NNZ 512 // Number of non-zero elements

void spmm_csr(const float values[NNZ], const int col_indices[NNZ], const int row_ptr[NUM_ROWS + 1], const float x[NUM_ROWS], float y[NUM_ROWS]) {
    for (int i = 0; i < NUM_ROWS; i++) {
        float sum = 0.0f;
        int start = row_ptr[i];
        int end = row_ptr[i + 1];
        for (int j = start; j < end; j++) {
            sum += values[j] * x[col_indices[j]];
        }
        y[i] = sum;
    }
}

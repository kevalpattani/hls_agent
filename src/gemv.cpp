#define N 128
#define M 128

void gemv(const float A[N][M], const float x[M], float y[N]) {
    for (int i = 0; i < N; i++) {
        float sum = 0.0f;
        for (int j = 0; j < M; j++) {
            sum += A[i][j] * x[j];
        }
        y[i] = sum;
    }
}

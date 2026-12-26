#ifndef C_FUNCTIONS_H
#define C_FUNCTIONS_H

/* Main functions */

int* LinearSearch(float Vec[], int Size, float Value);

void SelectionSort(float Vec[], int Size);

void DecHexa(unsigned int Dec);

double** MultiplyArr(double** Arr1, double** Arr2,
                     int RowsArr1, int ComDim, int ColsArr2);

void CoursesInfo(void);

float DetMat(float** Matrix, int Size);

float** InvMat(float** Matrix, int Size);

/* Supporting memory-management functions */

int* Int1DPtr(int Size);

float** Fl2DPtr(int Rows, int Cols);

void FreeFl2DPtr(float** Matrix, int Rows);

double** Dbl2DPtr(int Rows, int Cols);

void FreeDbl2DPtr(double** Matrix, int Rows);

/* Supporting matrix functions */

float** TransMat(float** Matrix, int Rows, int Cols);

float** CoFactor(float** Matrix, int Size);

#endif /* C_FUNCTIONS_H */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#include "C_Functions.h"

/* -------------------------------------------------------------------------
   Memory allocation and deallocation helper functions
   ------------------------------------------------------------------------- */

int* Int1DPtr(int Size) {
    int* PtrInt1D = (int*) malloc(Size * sizeof(int));
    if (PtrInt1D == NULL) {
        fprintf(stderr, "Memory allocation failed!");
        exit(-1);
    }
    return PtrInt1D;
}

float** Fl2DPtr(int Rows, int Cols) {
    float** FlPtr2D = (float**) malloc(Rows * sizeof(float*));
    if (FlPtr2D == NULL) {
        fprintf(stderr, "Memory allocation failed!");
        exit(-1);
    }
    for (int i = 0; i < Rows; i++) {
        FlPtr2D[i] = (float*) malloc(Cols * sizeof(float));
        if (FlPtr2D[i] == NULL) {
            fprintf(stderr, "Memory allocation for FlPtr2D [%d] failed!", i);
            exit(-1);
        }
    }
    return FlPtr2D;
}

void FreeFl2DPtr(float** Matrix, int Rows) {
    for (int i = 0; i < Rows; i++)
        free(Matrix[i]);
    free(Matrix);
    return;
}

double** Dbl2DPtr(int Rows, int Cols) {
    double** DblPtr2D = (double**) malloc(Rows * sizeof(double*));
    if (DblPtr2D == NULL) {
        fprintf(stderr, "Memory allocation failed!");
        exit(-1);
    }
    for (int i = 0; i < Rows; i++) {
        DblPtr2D[i] = (double*) malloc(Cols * sizeof(double));
        if (DblPtr2D[i] == NULL) {
            fprintf(stderr, "Memory allocation for DblPtr2D [%d] failed!", i);
            exit(-1);
        }
    }
    return DblPtr2D;
}

void FreeDbl2DPtr(double** Matrix, int Rows) {
    for (int i = 0; i < Rows; i++)
        free(Matrix[i]);
    free(Matrix);
    return;
}

/* -------------------------------------------------------------------------
   1. Linear Search in an Array
   ------------------------------------------------------------------------- */

int* LinearSearch(float Vec[], int Size, float Value) {
    int* Index = Int1DPtr(Size);
    int NO = 1;
    for (int i = 0; i < Size; ++i)
        if (Value == Vec[i]) {
            printf("\n Vec [%d] = %.2f. ", i, Value);
            Index[NO] = i;
            NO++;
        }
    Index[0] = NO - 1;
    return Index;
}

/* -------------------------------------------------------------------------
   2. Sorting Array Elements Using Selection Sort
   ------------------------------------------------------------------------- */

void SelectionSort(float Vec[], int Size) {
    int i, j, max;
    float Temp;
    for (i = 1; i < Size; ++i) {
        max = 0;
        for (j = 1; j < Size - i + 1; ++j)
            if (Vec[j] > Vec[max])
                max = j;
        if (max != Size - i) {
            Temp = Vec[max];
            Vec[max] = Vec[Size - i];
            Vec[Size - i] = Temp;
        }
    }
    printf("Vector [%d] = {", Size);
    for (int i = 0; i < Size - 1; i++)
        printf("%8.3f,", Vec[i]);
    printf("%8.3f  }", Vec[Size - 1]);
}

/* -------------------------------------------------------------------------
   3. Decimal to Hexadecimal Conversion
   ------------------------------------------------------------------------- */

void DecHexa(unsigned int Dec) {
    if (Dec > 15)
        DecHexa(Dec / 16);
    int remainder = Dec % 16;
    switch (remainder) {
        case 10: printf("a"); break;
        case 11: printf("b"); break;
        case 12: printf("c"); break;
        case 13: printf("d"); break;
        case 14: printf("e"); break;
        case 15: printf("f"); break;
        default: printf("%d", remainder); break;
    }
    return;
}

/* -------------------------------------------------------------------------
   4. Matrix Multiplication
   ------------------------------------------------------------------------- */

double** MultiplyArr(double** Arr1, double** Arr2,
                     int RowsArr1, int ComDim, int ColsArr2) {
    double** MultiArr = Dbl2DPtr(RowsArr1, ColsArr2);
    for (int i = 0; i < RowsArr1; i++) {
        for (int j = 0; j < ColsArr2; j++) {
            int k = ComDim;
            MultiArr[i][j] = 0;
            while (k > 0) {
                MultiArr[i][j] += Arr1[i][ComDim - k] * Arr2[ComDim - k][j];
                k--;
            }
        }
    }
    return MultiArr;
}

/* -------------------------------------------------------------------------
   5. Displaying Course Information
   ------------------------------------------------------------------------- */

void CoursesInfo(void) {
    typedef struct CoursesInfo {
        char Title[30];
        char Code[10];
        char Lecturer[30];
        char Department[30];
        char Semester[20];
        char Calender[20];
        char StartDate[20];
        char EndDate[20];
        char Time[20];
        int TotalStudents;
        int PassedStudents;
        int FailedStudents;
        float GPA;
    } Courses;

    int NoCourses;
    printf("Enter number of courses: \t");
    scanf("%d", &NoCourses);
    getchar();

    Courses* Course = (Courses*) malloc(NoCourses * sizeof(Courses));
    printf("Enter the prompted info: \n");
    for (int i = 0; i < NoCourses; i++) {
        printf("Course %d: \n", i + 1);
        printf("\t\t - Title: \t");
        fgets(Course[i].Title, sizeof(Course[i].Title), stdin);
        Course[i].Title[strcspn(Course[i].Title, "\n")] = 0;
        printf("\t\t - Code: \t");
        fgets(Course[i].Code, sizeof(Course[i].Code), stdin);
        Course[i].Code[strcspn(Course[i].Code, "\n")] = 0;
        printf("\t\t - Lecturer: \t");
        fgets(Course[i].Lecturer, sizeof(Course[i].Lecturer), stdin);
        Course[i].Lecturer[strcspn(Course[i].Lecturer, "\n")] = 0;
        printf("\t\t - Department: \t");
        fgets(Course[i].Department, sizeof(Course[i].Department), stdin);
        Course[i].Department[strcspn(Course[i].Department, "\n")] = 0;
        printf("\t\t - Semester: \t");
        fgets(Course[i].Semester, sizeof(Course[i].Semester), stdin);
        Course[i].Semester[strcspn(Course[i].Semester, "\n")] = 0;
        printf("\t\t - Calender: \t");
        fgets(Course[i].Calender, sizeof(Course[i].Calender), stdin);
        Course[i].Calender[strcspn(Course[i].Calender, "\n")] = 0;
        printf("\t\t - Start Date: \t");
        fgets(Course[i].StartDate, sizeof(Course[i].StartDate), stdin);
        Course[i].StartDate[strcspn(Course[i].StartDate, "\n")] = 0;
        printf("\t\t - End Date: \t");
        fgets(Course[i].EndDate, sizeof(Course[i].EndDate), stdin);
        Course[i].EndDate[strcspn(Course[i].EndDate, "\n")] = 0;
        printf("\t\t - Time: \t");
        fgets(Course[i].Time, sizeof(Course[i].Time), stdin);
        Course[i].Time[strcspn(Course[i].Time, "\n")] = 0;
        printf("\t\t - NO. Total students: \t");
        scanf("%d", &Course[i].TotalStudents);
        printf("\t\t - NO. Passed students: \t");
        scanf("%d", &Course[i].PassedStudents);
        printf("\t\t - NO. Failed Students: \t");
        scanf("%d", &Course[i].FailedStudents);
        printf("\t\t - GPA: \t");
        scanf("%f", &Course[i].GPA);
        getchar();
    }

    FILE* FilePtr;
    char FileName[100];
    printf("\n\t\tEnter a name for '.txt' file: \t");
    fgets(FileName, sizeof(FileName), stdin);
    FileName[strcspn(FileName, "\n")] = 0;
    FilePtr = fopen(FileName, "w");
    if (FilePtr == NULL) {
        perror("Error opening the file!");
        exit(EXIT_FAILURE);
    }

    fprintf(FilePtr, "\nNO. \tTitle\t\t\t\t\tCode\t\tLecturer  \t\t\t\tDepartment \t\t\t\t\tSemester\t\t\t\tCalender\t\t\t\t"
                     "Start Date \t\t\tEnd Date\t\t\t\tTime \t\t\t\t\tStudents\t\tPassed\t\tFailed\t\t  GPA\t");
    fprintf(FilePtr, "\n-----------------------------------------------------------------------------------------------------------------"
                     "-------------------------------------------------------------------------------------------------------------------------------------"
                     "------------- \n");
    for (int i = 0; i < NoCourses; i++)
        fprintf(FilePtr, "%-7d %-23s %-11s %-23s %-27s %-23s %-23s %-19s %-24s %-22s %-15d %-12d %-12d %-6.2f\n",
                i + 1, Course[i].Title, Course[i].Code, Course[i].Lecturer,
                Course[i].Department, Course[i].Semester, Course[i].Calender,
                Course[i].StartDate, Course[i].EndDate, Course[i].Time,
                Course[i].TotalStudents, Course[i].PassedStudents,
                Course[i].FailedStudents, Course[i].GPA);
    fclose(FilePtr);
    return;
}

/* -------------------------------------------------------------------------
   Matrix helper functions used by determinant and inverse calculations
   ------------------------------------------------------------------------- */

float** TransMat(float** Matrix, int Rows, int Cols) {
    float** TransMatPtr = Fl2DPtr(Cols, Rows);
    for (int i = 0; i < Rows; i++)
        for (int j = 0; j < Cols; j++)
            TransMatPtr[j][i] = Matrix[i][j];
    return TransMatPtr;
}

float DetMat(float** Matrix, int Size) {
    if (Size == 2)
        return (Matrix[0][0] * Matrix[1][1] - Matrix[0][1] * Matrix[1][0]);
    else {
        float Det = 0;
        for (int j = 0; j < Size; j++) {
            float** Mat1 = Fl2DPtr(Size - 1, Size - 1);
            int r = 0;
            for (int i = 1; i < Size; i++) {
                int s = 0;
                for (int p = 0; p < Size; p++) {
                    if (p == j)
                        continue;
                    Mat1[r][s] = Matrix[i][p];
                    s++;
                }
                r++;
            }
            Det += Matrix[0][j] * pow(-1, j) * DetMat(Mat1, Size - 1);
            FreeFl2DPtr(Mat1, Size - 1);
        }
        return Det;
    }
}

float** CoFactor(float** Matrix, int Size) {
    float** CoFactorMat = Fl2DPtr(Size, Size);
    for (int i = 0; i < Size; i++)
        for (int j = 0; j < Size; j++) {
            float** CoFacMat = Fl2DPtr(Size - 1, Size - 1);
            int r = 0;
            for (int p = 0; p < Size; p++) {
                int s = 0;
                if (p == i)
                    continue;
                for (int q = 0; q < Size; q++) {
                    if (q == j)
                        continue;
                    CoFacMat[r][s] = Matrix[p][q];
                    s++;
                }
                r++;
            }
            CoFactorMat[i][j] = pow(-1, i + j) * DetMat(CoFacMat, Size - 1);
            FreeFl2DPtr(CoFacMat, Size - 1);
        }
    return CoFactorMat;
}

/* -------------------------------------------------------------------------
   6. Calculating the Determinant of a Matrix
   ------------------------------------------------------------------------- */

/* DetMat is implemented above as a shared matrix helper function. */

/* -------------------------------------------------------------------------
   7. Calculating the Inverse of a Matrix
   ------------------------------------------------------------------------- */

float** InvMat(float** Matrix, int Size) {
    float Det = DetMat(Matrix, Size);
    if (Det == 0) {
        printf("This matrix is not invertible!");
        return NULL;
    }
    else {
        if (Size == 2) {
            float** InvertedMat = Fl2DPtr(Size, Size);
            InvertedMat[0][0] = Matrix[1][1] / Det;
            InvertedMat[1][1] = Matrix[0][0] / Det;
            InvertedMat[0][1] = -Matrix[0][1] / Det;
            InvertedMat[1][0] = -Matrix[1][0] / Det;
            return InvertedMat;
        }
        else {
            float** CoFactorMat = CoFactor(Matrix, Size);
            float** AdjMat = TransMat(CoFactorMat, Size, Size);
            FreeFl2DPtr(CoFactorMat, Size);
            float** InvertedMat = Fl2DPtr(Size, Size);
            for (int i = 0; i < Size; i++)
                for (int j = 0; j < Size; j++)
                    InvertedMat[i][j] = AdjMat[i][j] / Det;
            FreeFl2DPtr(AdjMat, Size);
            return InvertedMat;
        }
    }
}

/*
 * Experiment 6: Linux memory management commands and malloc/sbrk
 * Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    printf("Student: Jatin Khurana (2610990500), Chitkara University\n");
    printf("PID of this process : %d\n", getpid());

    void *start = sbrk(0);
    printf("Initial program break : %p\n", start);

    int *arr = (int *)malloc(5 * sizeof(int));
    if (arr == NULL)
    {
        printf("Memory allocation failed\n");
        return 1;
    }
    for (int i = 0; i < 5; i++)
        arr[i] = (i + 1) * 10;

    printf("Array allocated at     : %p\n", (void *)arr);
    printf("Break after malloc     : %p\n", sbrk(0));

    sbrk(4096);
    printf("Break after sbrk(4096) : %p\n", sbrk(0));

    for (int i = 0; i < 5; i++)
        printf("arr[%d] = %d\n", i, arr[i]);

    free(arr);
    return 0;
}

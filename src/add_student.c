#include "../include/student.h"

void add_student()
{
    FILE *fp;

    Student s;

    fp = fopen("students.txt", "a");

    if(fp == NULL)
    {
        printf("File error\n");
        return;
    }

    printf("Enter ID: ");
    scanf("%d", &s.id);

    printf("Enter Name: ");
    scanf("%s", s.name);

    printf("Enter Marks: ");
    scanf("%f", &s.marks);

    fprintf(fp, "%d %s %.2f\n", s.id, s.name, s.marks);

    fclose(fp);

    printf("Student added successfully\n");
}

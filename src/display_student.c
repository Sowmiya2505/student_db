#include "../include/student.h"

void display_students()
{
    FILE *fp;

    Student s;

    fp = fopen("students.txt", "r");

    if(fp == NULL)
    {
        printf("No records available\n");
        return;
    }

    printf("\nStudent Records\n\n");

    while(fscanf(fp,
                 "%d %s %f",
                 &s.id,
                 s.name,
                 &s.marks) != EOF)
    {
        printf("ID: %d\n", s.id);
        printf("Name: %s\n", s.name);
        printf("Marks: %.2f\n", s.marks);

        printf("-------------------\n");
    }

    fclose(fp);
}

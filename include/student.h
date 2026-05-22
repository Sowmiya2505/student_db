#ifndef STUDENT_H
#define STUDENT_H

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;

void add_student();
void search_student();
void display_students();

#endif

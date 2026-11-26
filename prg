#include <stdio.h>
#include <stdlib.h>

#define MAX 5

typedef struct {
    char data[MAX];
    int front, rear, size;
} CircularQueue;

void initializeQueue(CircularQueue *q) {
    q->front = 0;
    q->rear = -1;
    q->size = 0;
}

int isFull(CircularQueue *q) {
    return q->size == MAX;
}


int isEmpty(CircularQueue *q) {
    return q->size == 0;
}

void insertElement(CircularQueue *q, char element) {
    if (isFull(q)) {
        printf("Queue Overflow\n");
        return;
    }

    q->rear = (q->rear + 1) % MAX;
    q->data[q->rear] = element;
    q->size++;

    printf("Inserted element '%c'\n", element);
}

void deleteElement(CircularQueue *q) {
    char element;

    if (isEmpty(q)) {
        printf("Queue Underflow\n");
        return;
    }

    element = q->data[q->front];
    q->front = (q->front + 1) % MAX;
    q->size--;

    if (q->size == 0) {
        q->front = 0;
        q->rear = -1;
    }

    printf("Deleted element '%c'\n", element);
}

void displayStatus(CircularQueue *q) {
    int i;

    if (isEmpty(q)) {
        printf("Queue is empty\n");
        return;
    }

    for (i = 0; i < q->size; i++) {
        printf("%c ", q->data[(q->front + i) % MAX]);
    }

    printf("\n");
}

int main() {
    CircularQueue q;
    int choice;
    char element;

    initializeQueue(&q);

    do {
        printf("Circular Queue Menu:\n");
        printf("1. Insert Element\n");
        printf("2. Delete Element\n");
        printf("3. Display Queue Status\n");
        printf("4. Exit\n");
        printf("Enter your choice: ");

        scanf("%d", &choice);

        switch (choice) {
            case 1:
                printf("Enter the character to insert: ");
                scanf(" %c", &element);
                insertElement(&q, element);
                break;

            case 2:
                deleteElement(&q);
                break;

            case 3:
                displayStatus(&q);
                break;

            case 4:
                printf("Exit\n");
                break;

            default:
                printf("Invalid choice\n");
                break;
        }

    } while (choice != 4);

    return 0;
}
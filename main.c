#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <ctype.h>

/*
 * Purpose: Compare the user's answer with the correct answer
 *          and display immediate feedback.
 * Inputs: answer and correctAnswer (option letters A-D).
 * Output: 1 if correct, 0 if incorrect.
 */
int checkAnswer(char answer, char correctAnswer)
{
    if (answer == correctAnswer)
    {
        printf("Correct!\n");
        return 1;
    }
    else
    {
        printf("Wrong!\n");
        return 0;
    }
}

/*
 * Purpose: Display a question, validate the user's answer,
 *          and check whether the answer is correct.
 * Input: questionNumber (an integer from 1 to 5).
 * Output: 1 if correct, 0 if incorrect, or -1 if the question
 *         number is invalid or input is unavailable.
 */
int askQuestion(int questionNumber)
{
    char answer;
    char correctAnswer;
    int inputChar;
    int extraInput;

    switch (questionNumber)
    {
    case 1:
        printf("\nWhat is 5 + 3?\n");
        printf("A) 6\nB) 7\nC) 8\nD) 9\n");
        correctAnswer = 'C';
        break;

    case 2:
        printf("\nWhat is 10 - 4?\n");
        printf("A) 5\nB) 6\nC) 7\nD) 8\n");
        correctAnswer = 'B';
        break;

    case 3:
        printf("\nWhat is 4 * 5?\n");
        printf("A) 15\nB) 18\nC) 25\nD) 20\n");
        correctAnswer = 'D';
        break;

    case 4:
        printf("\nWhat is 20 / 4?\n");
        printf("A) 5\nB) 4\nC) 6\nD) 8\n");
        correctAnswer = 'A';
        break;

    case 5:
        printf("\nWhat is 12 + 9?\n");
        printf("A) 19\nB) 20\nC) 21\nD) 22\n");
        correctAnswer = 'C';
        break;

    default:
        printf("Invalid question number.\n");
        return -1;
    }

    // Repeat until the user enters a single valid option letter.
    do
    {
        printf("Choose an answer (A-D): ");

        if (scanf(" %c", &answer) != 1)
        {
            return -1;
        }

        // Accept both lowercase and uppercase option letters.
        answer = toupper((unsigned char)answer);
        extraInput = 0;

        // Clear the rest of the line without getting stuck at EOF.
        // Reject answers that contain additional non-whitespace characters.
        while ((inputChar = getchar()) != '\n' && inputChar != EOF)
        {
            if (!isspace(inputChar))
            {
                extraInput = 1;
            }
        }

        if (answer < 'A' || answer > 'D' || extraInput)
        {
            printf("Invalid answer. Enter a single letter (A-D).\n");
        }

    } while (answer < 'A' || answer > 'D' || extraInput);

    return checkAnswer(answer, correctAnswer);
}

/*
 * Purpose: Randomize the questions, run the quiz, track the score,
 *          and display the final result.
 * Input: None.
 * Output: 0 on successful completion, 1 if the quiz ends early.
 */
int main(void)
{
    int score = 0;
    int questions[5] = {1, 2, 3, 4, 5};

    printf("Welcome to the Math Quiz!\n");

    // Seed the random number generator using the current time.
    srand(time(NULL));

    // Fisher-Yates shuffle: swap each question with a random
    // question at or before its index, without repeating questions.
    for (int i = 4; i > 0; i--)
    {
        int j = rand() % (i + 1);
        int tempQuestion = questions[i];
        questions[i] = questions[j];
        questions[j] = tempQuestion;
    }

    // Ask all five questions in their randomized order.
    for (int answeredQuestions = 0; answeredQuestions < 5; answeredQuestions++)
    {
        int questionScore = askQuestion(questions[answeredQuestions]);

        if (questionScore == -1)
        {
            printf("\nQuiz ended before all questions were answered.\n");
            return 1;
        }

        score = score + questionScore;
        printf("Score: %d / %d\n", score, answeredQuestions + 1);
    }

    printf("\nYour final score is %d out of 5\n", score);

    return 0;
}

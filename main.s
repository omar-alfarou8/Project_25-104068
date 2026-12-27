# Simple Quiz Game - x86-64 AT&T assembly (Windows / MinGW)
# Only the three project functions are defined here.
# Standard C library routines are called as external functions.

.section .rdata,"dr"
correctMsg: .asciz "Correct!\n"
wrongMsg:   .asciz "Wrong!\n"
question1:  .asciz "\nWhat is 5 + 3?\nA) 6\nB) 7\nC) 8\nD) 9\n"
question2:  .asciz "\nWhat is 10 - 4?\nA) 5\nB) 6\nC) 7\nD) 8\n"
question3:  .asciz "\nWhat is 4 * 5?\nA) 15\nB) 18\nC) 25\nD) 20\n"
question4:  .asciz "\nWhat is 20 / 4?\nA) 5\nB) 4\nC) 6\nD) 8\n"
question5:  .asciz "\nWhat is 12 + 9?\nA) 19\nB) 20\nC) 21\nD) 22\n"
prompt:     .asciz "Choose an answer (A-D): "
inputFmt:   .asciz " %c"
invalidAns: .asciz "Invalid answer. Enter a single letter (A-D).\n"
invalidQ:   .asciz "Invalid question number.\n"
welcome:    .asciz "Welcome to the Math Quiz!\n"
scoreFmt:   .asciz "Score: %d / %d\n"
finalFmt:   .asciz "\nYour final score is %d out of 5\n"
endedMsg:   .asciz "\nQuiz ended before all questions were answered.\n"

.text
.globl checkAnswer
.globl askQuestion
.globl main

# int checkAnswer(char answer, char correctAnswer)
# CL = answer, DL = correctAnswer; EAX = result
checkAnswer:
    pushq %rbp
    movq %rsp, %rbp
    subq $32, %rsp            # Windows call shadow space

    cmpb %dl, %cl
    jne .wrong

    leaq correctMsg(%rip), %rcx
    call printf
    movl $1, %eax
    jmp .checkDone

.wrong:
    leaq wrongMsg(%rip), %rcx
    call printf
    movl $0, %eax

.checkDone:
    leave
    ret


# int askQuestion(int questionNumber)
# ECX = questionNumber; EAX = 1, 0 or -1
# -1(%rbp): answer
# -2(%rbp): correctAnswer
# -8(%rbp): extraInput
askQuestion:
    pushq %rbp
    movq %rsp, %rbp
    subq $48, %rsp

    # Select the question (switch statement).
    cmpl $1, %ecx
    je .q1
    cmpl $2, %ecx
    je .q2
    cmpl $3, %ecx
    je .q3
    cmpl $4, %ecx
    je .q4
    cmpl $5, %ecx
    je .q5

    leaq invalidQ(%rip), %rcx
    call printf
    jmp .questionError

.q1:
    leaq question1(%rip), %rcx
    movb $67, -2(%rbp)        # C
    jmp .showQuestion

.q2:
    leaq question2(%rip), %rcx
    movb $66, -2(%rbp)        # B
    jmp .showQuestion

.q3:
    leaq question3(%rip), %rcx
    movb $68, -2(%rbp)        # D
    jmp .showQuestion

.q4:
    leaq question4(%rip), %rcx
    movb $65, -2(%rbp)        # A
    jmp .showQuestion

.q5:
    leaq question5(%rip), %rcx
    movb $67, -2(%rbp)        # C

.showQuestion:
    call printf

.readAnswer:
    leaq prompt(%rip), %rcx
    call printf

    leaq inputFmt(%rip), %rcx
    leaq -1(%rbp), %rdx
    call scanf
    cmpl $1, %eax
    jne .questionError

    # Convert lowercase to uppercase.
    movzbl -1(%rbp), %ecx
    call toupper
    movb %al, -1(%rbp)
    movl $0, -8(%rbp)

.clearInput:
    call getchar
    cmpl $10, %eax            # newline
    je .validate
    cmpl $-1, %eax            # EOF
    je .validate

    movl %eax, %ecx
    call isspace
    testl %eax, %eax
    jne .clearInput
    movl $1, -8(%rbp)
    jmp .clearInput

.validate:
    cmpb $65, -1(%rbp)        # below A?
    jb .badAnswer
    cmpb $68, -1(%rbp)        # above D?
    ja .badAnswer
    cmpl $0, -8(%rbp)
    jne .badAnswer

    # return checkAnswer(answer, correctAnswer)
    movzbl -1(%rbp), %ecx
    movzbl -2(%rbp), %edx
    call checkAnswer
    jmp .questionDone

.badAnswer:
    leaq invalidAns(%rip), %rcx
    call printf
    jmp .readAnswer

.questionError:
    movl $-1, %eax

.questionDone:
    leave
    ret


# int main(void)
# -4(%rbp):  score
# -24(%rbp): questions[0] (five consecutive 4-byte integers)
# -28(%rbp): i
# -32(%rbp): answeredQuestions
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $64, %rsp

    movl $0, -4(%rbp)
    movl $1, -24(%rbp)
    movl $2, -20(%rbp)
    movl $3, -16(%rbp)
    movl $4, -12(%rbp)
    movl $5, -8(%rbp)

    leaq welcome(%rip), %rcx
    call printf

    # srand(time(NULL))
    movq $0, %rcx
    call _time64
    movl %eax, %ecx
    call srand

    # Fisher-Yates shuffle.
    movl $4, -28(%rbp)

.shuffle:
    cmpl $0, -28(%rbp)
    jle .startQuiz

    # j = rand() % (i + 1)
    call rand
    movl -28(%rbp), %ecx
    addl $1, %ecx
    cltd
    idivl %ecx                # EDX = j (remainder)

    # Swap questions[i] and questions[j].
    movslq -28(%rbp), %rax    # RAX = i
    movslq %edx, %rdx        # RDX = j
    movl -24(%rbp,%rax,4), %r8d
    movl -24(%rbp,%rdx,4), %r9d
    movl %r9d, -24(%rbp,%rax,4)
    movl %r8d, -24(%rbp,%rdx,4)

    subl $1, -28(%rbp)
    jmp .shuffle

.startQuiz:
    movl $0, -32(%rbp)

.quizLoop:
    cmpl $5, -32(%rbp)
    jge .finalScore

    # questionScore = askQuestion(questions[answeredQuestions])
    movslq -32(%rbp), %rax
    movl -24(%rbp,%rax,4), %ecx
    call askQuestion

    cmpl $-1, %eax
    je .earlyEnd

    # score += questionScore
    addl %eax, -4(%rbp)

    # printf("Score: %d / %d\n", score, answeredQuestions + 1)
    leaq scoreFmt(%rip), %rcx
    movl -4(%rbp), %edx
    movl -32(%rbp), %r8d
    addl $1, %r8d
    call printf

    addl $1, -32(%rbp)
    jmp .quizLoop

.finalScore:
    leaq finalFmt(%rip), %rcx
    movl -4(%rbp), %edx
    call printf

    movl $0, %eax
    jmp .mainDone

.earlyEnd:
    leaq endedMsg(%rip), %rcx
    call printf
    movl $1, %eax

.mainDone:
    leave
    ret

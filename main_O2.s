	.file	"main.c"
	.text
	.p2align 4
	.def	printf;	.scl	3;	.type	32;	.endef
	.seh_proc	printf
printf:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	leaq	88(%rsp), %rsi
	movq	%rdx, 88(%rsp)
	movq	%rcx, %rbx
	movl	$1, %ecx
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	movq	%rsi, 40(%rsp)
	call	*__imp___acrt_iob_func(%rip)
	movq	%rsi, %r8
	movq	%rbx, %rdx
	movq	%rax, %rcx
	call	__mingw_vfprintf
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii " %c\0"
	.text
	.p2align 4
	.def	scanf.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	scanf.constprop.0
scanf.constprop.0:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	xorl	%ecx, %ecx
	leaq	72(%rsp), %rbx
	movq	%rdx, 72(%rsp)
	movq	%r8, 80(%rsp)
	movq	%r9, 88(%rsp)
	movq	%rbx, 40(%rsp)
	call	*__imp___acrt_iob_func(%rip)
	movq	%rbx, %r8
	leaq	.LC0(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_vfscanf
	addq	$48, %rsp
	popq	%rbx
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC1:
	.ascii "Correct!\12\0"
.LC2:
	.ascii "Wrong!\12\0"
	.text
	.p2align 4
	.globl	checkAnswer
	.def	checkAnswer;	.scl	2;	.type	32;	.endef
	.seh_proc	checkAnswer
checkAnswer:
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	cmpb	%dl, %cl
	je	.L7
	leaq	.LC2(%rip), %rcx
	call	printf
	xorl	%eax, %eax
	addq	$40, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	leaq	.LC1(%rip), %rcx
	call	printf
	movl	$1, %eax
	addq	$40, %rsp
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC3:
	.ascii "\12What is 5 + 3?\12\0"
.LC4:
	.ascii "A) 6\12B) 7\12C) 8\12D) 9\12\0"
.LC5:
	.ascii "\12What is 10 - 4?\12\0"
.LC6:
	.ascii "A) 5\12B) 6\12C) 7\12D) 8\12\0"
.LC7:
	.ascii "\12What is 4 * 5?\12\0"
.LC8:
	.ascii "A) 15\12B) 18\12C) 25\12D) 20\12\0"
.LC9:
	.ascii "\12What is 20 / 4?\12\0"
.LC10:
	.ascii "A) 5\12B) 4\12C) 6\12D) 8\12\0"
.LC11:
	.ascii "\12What is 12 + 9?\12\0"
.LC12:
	.ascii "A) 19\12B) 20\12C) 21\12D) 22\12\0"
.LC13:
	.ascii "Invalid question number.\12\0"
.LC14:
	.ascii "Choose an answer (A-D): \0"
	.align 8
.LC15:
	.ascii "Invalid answer. Enter a single letter (A-D).\12\0"
	.text
	.p2align 4
	.globl	askQuestion
	.def	askQuestion;	.scl	2;	.type	32;	.endef
	.seh_proc	askQuestion
askQuestion:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	cmpl	$5, %ecx
	ja	.L9
	leaq	.L11(%rip), %rdx
	movl	%ecx, %ecx
	movslq	(%rdx,%rcx,4), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section .rdata,"dr"
	.align 4
.L11:
	.long	.L9-.L11
	.long	.L15-.L11
	.long	.L14-.L11
	.long	.L13-.L11
	.long	.L12-.L11
	.long	.L10-.L11
	.text
.L10:
	leaq	.LC11(%rip), %rcx
	call	printf
	leaq	.LC12(%rip), %rcx
	call	printf
.L16:
	movb	$67, 47(%rsp)
.L17:
	movq	__imp_toupper(%rip), %r15
	movq	__imp_isspace(%rip), %rdi
	leaq	.LC14(%rip), %r14
	leaq	63(%rsp), %r13
	leaq	.LC0(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L19:
	movq	%r14, %rcx
	call	printf
	movq	%r13, %rdx
	movq	%r12, %rcx
	call	scanf.constprop.0
	movl	%eax, %ebp
	cmpl	$1, %eax
	jne	.L18
	movzbl	63(%rsp), %ecx
	xorl	%ebx, %ebx
	movl	$1, %esi
	call	*%r15
	movb	%al, 63(%rsp)
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L38:
	cmpl	$-1, %eax
	je	.L31
	call	*%rdi
	testl	%eax, %eax
	cmove	%esi, %ebx
.L22:
	call	getchar
	movl	%eax, %ecx
	cmpl	$10, %eax
	jne	.L38
.L31:
	movzbl	63(%rsp), %eax
	leal	-65(%rax), %edx
	cmpb	$3, %dl
	ja	.L26
	testl	%ebx, %ebx
	jne	.L39
.L27:
	cmpb	%al, 47(%rsp)
	je	.L40
	leaq	.LC2(%rip), %rcx
	xorl	%ebp, %ebp
	call	printf
.L8:
	movl	%ebp, %eax
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L15:
	leaq	.LC3(%rip), %rcx
	call	printf
	leaq	.LC4(%rip), %rcx
	call	printf
	jmp	.L16
.L13:
	leaq	.LC7(%rip), %rcx
	call	printf
	leaq	.LC8(%rip), %rcx
	call	printf
	movb	$68, 47(%rsp)
	jmp	.L17
.L12:
	leaq	.LC9(%rip), %rcx
	call	printf
	leaq	.LC10(%rip), %rcx
	call	printf
	movb	$65, 47(%rsp)
	jmp	.L17
.L14:
	leaq	.LC5(%rip), %rcx
	call	printf
	leaq	.LC6(%rip), %rcx
	call	printf
	movb	$66, 47(%rsp)
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L39:
	leaq	.LC15(%rip), %rcx
	call	printf
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L26:
	leaq	.LC15(%rip), %rcx
	call	printf
	movzbl	63(%rsp), %eax
	leal	-65(%rax), %edx
	cmpb	$3, %dl
	ja	.L19
	andl	$1, %ebx
	jne	.L19
	jmp	.L27
.L9:
	leaq	.LC13(%rip), %rcx
	call	printf
.L18:
	movl	$-1, %ebp
	jmp	.L8
.L40:
	leaq	.LC1(%rip), %rcx
	call	printf
	jmp	.L8
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
.LC17:
	.ascii "Welcome to the Math Quiz!\12\0"
	.align 8
.LC18:
	.ascii "\12Quiz ended before all questions were answered.\12\0"
.LC19:
	.ascii "Score: %d / %d\12\0"
	.align 8
.LC20:
	.ascii "\12Your final score is %d out of 5\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movl	$5, %esi
	call	__main
	leaq	32(%rsp), %rdi
	leaq	48(%rsp), %rbx
	movdqa	.LC16(%rip), %xmm0
	leaq	.LC17(%rip), %rcx
	movl	$5, 48(%rsp)
	movaps	%xmm0, 32(%rsp)
	call	printf
	xorl	%ecx, %ecx
	call	*__imp__time64(%rip)
	movl	%eax, %ecx
	call	srand
.L42:
	call	rand
	subq	$4, %rbx
	cltd
	idivl	%esi
	movl	4(%rbx), %eax
	subl	$1, %esi
	movslq	%edx, %rdx
	movl	32(%rsp,%rdx,4), %ecx
	movl	%ecx, 4(%rbx)
	movl	%eax, 32(%rsp,%rdx,4)
	cmpq	%rdi, %rbx
	jne	.L42
	movl	$1, %ebx
	xorl	%esi, %esi
	leaq	.LC19(%rip), %rbp
.L45:
	movl	-4(%rdi,%rbx,4), %ecx
	call	askQuestion
	cmpl	$-1, %eax
	je	.L48
	addl	%eax, %esi
	movl	%ebx, %r8d
	movq	%rbp, %rcx
	addq	$1, %rbx
	movl	%esi, %edx
	call	printf
	cmpq	$6, %rbx
	jne	.L45
	movl	%esi, %edx
	leaq	.LC20(%rip), %rcx
	call	printf
	xorl	%eax, %eax
.L41:
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L48:
	leaq	.LC18(%rip), %rcx
	call	printf
	movl	$1, %eax
	jmp	.L41
	.seh_endproc
	.section .rdata,"dr"
	.align 16
.LC16:
	.long	1
	.long	2
	.long	3
	.long	4
	.ident	"GCC: (MinGW-W64 x86_64-msvcrt-posix-seh, built by Brecht Sanders) 13.1.0"
	.def	__mingw_vfprintf;	.scl	2;	.type	32;	.endef
	.def	__mingw_vfscanf;	.scl	2;	.type	32;	.endef
	.def	getchar;	.scl	2;	.type	32;	.endef
	.def	srand;	.scl	2;	.type	32;	.endef
	.def	rand;	.scl	2;	.type	32;	.endef

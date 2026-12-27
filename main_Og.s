	.file	"main.c"
	.text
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
	movq	%rcx, %rbx
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rsi
	movq	%rsi, 40(%rsp)
	movl	$1, %ecx
	call	*__imp___acrt_iob_func(%rip)
	movq	%rax, %rcx
	movq	%rsi, %r8
	movq	%rbx, %rdx
	call	__mingw_vfprintf
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.def	scanf;	.scl	3;	.type	32;	.endef
	.seh_proc	scanf
scanf:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%rcx, %rbx
	movq	%rdx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	leaq	88(%rsp), %rsi
	movq	%rsi, 40(%rsp)
	movl	$0, %ecx
	call	*__imp___acrt_iob_func(%rip)
	movq	%rax, %rcx
	movq	%rsi, %r8
	movq	%rbx, %rdx
	call	__mingw_vfscanf
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "Correct!\12\0"
.LC1:
	.ascii "Wrong!\12\0"
	.text
	.globl	checkAnswer
	.def	checkAnswer;	.scl	2;	.type	32;	.endef
	.seh_proc	checkAnswer
checkAnswer:
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	cmpb	%dl, %cl
	je	.L6
	leaq	.LC1(%rip), %rcx
	call	printf
	movl	$0, %eax
.L3:
	addq	$40, %rsp
	ret
.L6:
	leaq	.LC0(%rip), %rcx
	call	printf
	movl	$1, %eax
	jmp	.L3
	.seh_endproc
	.section .rdata,"dr"
.LC2:
	.ascii "\12What is 5 + 3?\12\0"
.LC3:
	.ascii "A) 6\12B) 7\12C) 8\12D) 9\12\0"
.LC4:
	.ascii "\12What is 10 - 4?\12\0"
.LC5:
	.ascii "A) 5\12B) 6\12C) 7\12D) 8\12\0"
.LC6:
	.ascii "\12What is 4 * 5?\12\0"
.LC7:
	.ascii "A) 15\12B) 18\12C) 25\12D) 20\12\0"
.LC8:
	.ascii "\12What is 20 / 4?\12\0"
.LC9:
	.ascii "A) 5\12B) 4\12C) 6\12D) 8\12\0"
.LC10:
	.ascii "\12What is 12 + 9?\12\0"
.LC11:
	.ascii "A) 19\12B) 20\12C) 21\12D) 22\12\0"
.LC12:
	.ascii "Invalid question number.\12\0"
.LC13:
	.ascii "Choose an answer (A-D): \0"
.LC14:
	.ascii " %c\0"
	.align 8
.LC15:
	.ascii "Invalid answer. Enter a single letter (A-D).\12\0"
	.text
	.globl	askQuestion
	.def	askQuestion;	.scl	2;	.type	32;	.endef
	.seh_proc	askQuestion
askQuestion:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	cmpl	$5, %ecx
	ja	.L8
	movl	%ecx, %ecx
	leaq	.L10(%rip), %rdx
	movslq	(%rdx,%rcx,4), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section .rdata,"dr"
	.align 4
.L10:
	.long	.L8-.L10
	.long	.L14-.L10
	.long	.L13-.L10
	.long	.L12-.L10
	.long	.L11-.L10
	.long	.L9-.L10
	.text
.L14:
	leaq	.LC2(%rip), %rcx
	call	printf
	leaq	.LC3(%rip), %rcx
	call	printf
	movl	$67, %edi
	jmp	.L23
.L13:
	leaq	.LC4(%rip), %rcx
	call	printf
	leaq	.LC5(%rip), %rcx
	call	printf
	movl	$66, %edi
	jmp	.L23
.L12:
	leaq	.LC6(%rip), %rcx
	call	printf
	leaq	.LC7(%rip), %rcx
	call	printf
	movl	$68, %edi
	jmp	.L23
.L11:
	leaq	.LC8(%rip), %rcx
	call	printf
	leaq	.LC9(%rip), %rcx
	call	printf
	movl	$65, %edi
	jmp	.L23
.L9:
	leaq	.LC10(%rip), %rcx
	call	printf
	leaq	.LC11(%rip), %rcx
	call	printf
	movl	$67, %edi
	jmp	.L23
.L8:
	leaq	.LC12(%rip), %rcx
	call	printf
	movl	$-1, %eax
	jmp	.L7
.L27:
	movzbl	47(%rsp), %ecx
	call	*__imp_toupper(%rip)
	movb	%al, 47(%rsp)
	movl	$0, %esi
.L17:
	call	getchar
	movl	%eax, %ecx
	cmpl	$10, %eax
	je	.L19
	cmpl	$-1, %eax
	je	.L19
	call	*__imp_isspace(%rip)
	testl	%eax, %eax
	jne	.L17
	movl	%ebx, %esi
	jmp	.L17
.L19:
	movzbl	47(%rsp), %eax
	subl	$65, %eax
	cmpb	$3, %al
	ja	.L21
	testl	%esi, %esi
	je	.L22
.L21:
	leaq	.LC15(%rip), %rcx
	call	printf
.L22:
	movzbl	47(%rsp), %eax
	leal	-65(%rax), %edx
	cmpb	$3, %dl
	ja	.L23
	testl	%esi, %esi
	je	.L26
.L23:
	leaq	.LC13(%rip), %rcx
	call	printf
	leaq	47(%rsp), %rdx
	leaq	.LC14(%rip), %rcx
	call	scanf
	movl	%eax, %ebx
	cmpl	$1, %eax
	je	.L27
	movl	$-1, %eax
.L7:
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L26:
	movsbl	%dil, %edx
	movsbl	%al, %ecx
	call	checkAnswer
	jmp	.L7
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
.LC16:
	.ascii "Welcome to the Math Quiz!\12\0"
	.align 8
.LC17:
	.ascii "\12Quiz ended before all questions were answered.\12\0"
.LC18:
	.ascii "Score: %d / %d\12\0"
	.align 8
.LC19:
	.ascii "\12Your final score is %d out of 5\12\0"
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	call	__main
	movl	$1, 32(%rsp)
	movl	$2, 36(%rsp)
	movl	$3, 40(%rsp)
	movl	$4, 44(%rsp)
	movl	$5, 48(%rsp)
	leaq	.LC16(%rip), %rcx
	call	printf
	movl	$0, %ecx
	call	*__imp__time64(%rip)
	movl	%eax, %ecx
	call	srand
	movl	$4, %ebx
	jmp	.L29
.L30:
	call	rand
	leal	1(%rbx), %ecx
	cltd
	idivl	%ecx
	movslq	%ebx, %rax
	movl	32(%rsp,%rax,4), %ecx
	movslq	%edx, %rdx
	movl	32(%rsp,%rdx,4), %r8d
	movl	%r8d, 32(%rsp,%rax,4)
	movl	%ecx, 32(%rsp,%rdx,4)
	subl	$1, %ebx
.L29:
	testl	%ebx, %ebx
	jg	.L30
	movl	$0, %ebx
	movl	$0, %esi
.L31:
	cmpl	$4, %ebx
	jg	.L35
	movslq	%ebx, %rax
	movl	32(%rsp,%rax,4), %ecx
	call	askQuestion
	cmpl	$-1, %eax
	je	.L36
	addl	%eax, %esi
	addl	$1, %ebx
	movl	%ebx, %r8d
	movl	%esi, %edx
	leaq	.LC18(%rip), %rcx
	call	printf
	jmp	.L31
.L36:
	leaq	.LC17(%rip), %rcx
	call	printf
	movl	$1, %eax
	jmp	.L28
.L35:
	movl	%esi, %edx
	leaq	.LC19(%rip), %rcx
	call	printf
	movl	$0, %eax
.L28:
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.ident	"GCC: (MinGW-W64 x86_64-msvcrt-posix-seh, built by Brecht Sanders) 13.1.0"
	.def	__mingw_vfprintf;	.scl	2;	.type	32;	.endef
	.def	__mingw_vfscanf;	.scl	2;	.type	32;	.endef
	.def	getchar;	.scl	2;	.type	32;	.endef
	.def	srand;	.scl	2;	.type	32;	.endef
	.def	rand;	.scl	2;	.type	32;	.endef

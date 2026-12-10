Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918727;
	b=RUrOFUeXEq4FiU4Fh6dHDMiuggYlJcaqYJ9235bABQUMw0qq821hJPQGqYnBVIxvU7CE
	 y3FfDBtoVnqWEtT3D3tTvjsabWsjMQoh/Qe508A6n0IpTmf4yzEcf0BYgHS8aEzE9NLNa
	 e70i310RMEan/E3vxEysYKqYOOJ61xA/Xt3ABfPxHb4u6e6U5whght+3o0Qf2uAdahdsf
	 fzupQWYfQ6G6+W/OzimY6YKXbS63p6ujvbJJup5SgD6o2rR4PO265bbtC40JGPHQpH/82
	 VOz05U08BjG+XicXIL3puISgU6Nzp4t0rBjvD33MRZ72MRgKDzJmbr/8IJvnwiWMb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qN0rCL4JzRP/BYqWrxZ7E07zi4wtGV73GL1UGMjsTj0=;
	b=y5FLCQEm5S0Drj1O6hPVT9zATrqZbgoHw+s9W/7rw4u+kXHMTvNHcCirBW9TBkgiheH9
	 2UoyjDWxCBQGHonSDOu1IkcnWvbaxdEPgMI1TyI8BAVklFuLdGWkUm3sNhM760FugqPcD
	 oc91UZpGLqfZkqKzUzc4nOObMG3SGF0PRvXFG25kZ+rvLmlVKaLW9fzyEAh5fujIui6Bo
	 1wHROiGorMlzUtY1dz7/BuXMWnWkUGafhG1xOL2HBsnGuRLBrqBIZy2U/JH5OAChU0Y9h
	 AFPHk25H2lCijc6gXIcTzK8qxXp6VtZd3HRoro7I27ZPbwYbRzUbI161PHIF+XATKvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiyDloh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F3E606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiyDloh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79611F0092B;
	Thu, 10 Dec 2026 16:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918726;
	bh=qN0rCL4JzRP/BYqWrxZ7E07zi4wtGV73GL1UGMjsTj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JiyDloh3hLQUj6oJkYvQ0alui3dY+mzlJ3NHwY8DnRkBvi28YYNINnvtb/DzPPesv
	 ek++F5JORss082Tw53HDpXV+q5yeQT0QrDGWFNbIuzLXqXOPi8r23QeuyU/yfwKvkG
	 ujyQV91dWhN/hGYeOnaIK4bOzpp7aU+ahv4fd/6Oc4L0y8Xtj64kqLjba1HtibOydH
	 67MzuQEmmGTbWSUNmvIJKiFdptXpSg5TdLL/9V3WWy9p/eE+opwQJpvUYB8b3wyFrQ
	 cGcp2g+rrBFNd2H9dSR3TT8dGaa/D6E8aaFqJKNRMEUM/02ehCRZ5Q70sX2JgDhvIm
	 Wmn6Tokf4WjxQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Atish Patra <atishp@meta.com>,
	Thomas Gleixner <tglx@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] x86/entry: Make SafeRET robust also against NMIs
Date: Thu, 10 Dec 2026 11:05:24 -0500
Message-ID: <20261210160454.3541412-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121054-oxidize-muscular-2ee9@gregkh>
References: <2026121054-oxidize-muscular-2ee9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Atish Patra <atishp@meta.com>

[ Upstream commit 86d477c009ed7f3a24b420b7f4aa314fabe36be3 ]

On NMI entry, the kernel copies three exception frames which are used in
crazy ways in order to be able to handle nested NMIs.

However, when that handler interrupts a SafeRET sequence of a #VC
exception, it would copy the SafeRET-unfixed rSP and rIP into those
frames.

paranoid_entry() later will fix up the original frame but the IRET frame
which is the one actually used to return from the NMI handler remains
unfixed, leaving the two frames inconsistent.

And because this is a #VC exception which gets to use
__sev_es_ist_enter() to handle NMIs raised in the #VC exception entry
code, that function will use the fixed up stack pointer from pt_regs.

However, in doing so, it will overwrite the return address which the
stale IRET frame still needs, leading up to the NMI returning to the
old, now stale VC stack slot.

Convert the SafeRET frame fixup code to asm and change it so that it
can get a frame passed in and it can correct it before it gets worked on
later.

And because it is an asm macro, it doesn't need the LFENCE speculation
stopper anymore.

Fixes: 7e7f81cf6f5c ("x86/bugs: Make Safe-RET robust against interrupt injection")
Signed-off-by: Atish Patra <atishp@meta.com>
Co-developed-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: <stable@kernel.org>
[ sashal: Added an include so the assembler can resolve the existing RIP and RSP offsets. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/entry/entry_64.S            |  8 ++-
 arch/x86/include/asm/nospec-branch.h | 86 +++++++++++++++-------------
 arch/x86/kernel/cpu/bugs.c           | 39 -------------
 arch/x86/lib/retpoline.S             |  6 +-
 4 files changed, 55 insertions(+), 84 deletions(-)

diff --git a/arch/x86/entry/entry_64.S b/arch/x86/entry/entry_64.S
index 5c27bca6a3e7a..70f8352fec080 100644
--- a/arch/x86/entry/entry_64.S
+++ b/arch/x86/entry/entry_64.S
@@ -18,6 +18,7 @@
  * - SYM_FUNC_START/END:Define functions in the symbol table.
  * - idtentry:		Define exception entry points.
  */
+#include <asm/ptrace-abi.h>
 #include <linux/export.h>
 #include <linux/linkage.h>
 #include <asm/segment.h>
@@ -936,7 +937,7 @@ SYM_CODE_START(paranoid_entry)
 	IBRS_ENTER save_reg=%r15
 	UNTRAIN_RET_FROM_CALL
 
-	HANDLE_INTR_SAFERET 8(%rsp)
+	FIXUP_INTR_SAFERET %rsp
 
 	RET
 SYM_CODE_END(paranoid_entry)
@@ -1043,7 +1044,7 @@ SYM_CODE_START(error_entry)
 
 	VALIDATE_UNRET_END
 
-	HANDLE_INTR_SAFERET 8(%rsp)
+	FIXUP_INTR_SAFERET %rsp
 
 	cmpq	$.Lgs_change, RIP+8(%rsp)
 	jne	.Lerror_entry_done_lfence
@@ -1204,6 +1205,9 @@ SYM_CODE_START(asm_exc_nmi)
 	jmp	swapgs_restore_regs_and_return_to_usermode
 
 .Lnmi_from_kernel:
+	/* Repair the source frame before inspecting or copying it. */
+	FIXUP_NMI_INTR_SAFERET %rsp
+
 	/*
 	 * Here's what our stack frame will look like:
 	 * +---------------------------------------------------------+
diff --git a/arch/x86/include/asm/nospec-branch.h b/arch/x86/include/asm/nospec-branch.h
index ac6a67914b2d7..e7441f0c7aee9 100644
--- a/arch/x86/include/asm/nospec-branch.h
+++ b/arch/x86/include/asm/nospec-branch.h
@@ -184,45 +184,39 @@
  *
  * The Safe-RET sequence is:
  *
- * CALL
- * LEA 8(%RSP), %RSP
- * RET
+ *	CALL	L1
+ * L1:	LEA	8(%RSP), %RSP
+ * L2:	RET
  *
- * The two CMPs below check whether RIP points to after the CALL or after the
- * LEA.
+ * The C equivalent of the ASM sequence below is:
  *
- * The LFENCE below is to address this particular speculation case:
+ *	if (ptr->RIP > L2)	// After RET?
+ *		goto done;
+ *	if (ptr->RIP < L1)	// Before LEA ?
+ *		goto done;
+ *	if (ptr->RIP == L1)	// At LEA ?
+ *		ptr->RSP += 8;	// Emulate LEA
+ *	tmp = *ptr->RSP;	// Read original return IP
+ *	ptr->RIP = tmp;		// Overwrite interrupt return IP
+ *	ptr->RSP += 8;		// Emulate RET
  *
- * 1. Userspace runs and poisons the BTB around the safe-RET routine
- *
- * 2. Userspace triggers some kind of exception
- *
- * 3. Kernel executes error_entry() and mis-speculates the branch into thinking
- *    it actually came from kernel space
- *
- * 4. The kernel then further mis-speculates that the exception occurred due
- *    to an interrupted safe-RET
- *
- * 5. The handle_interrupted_saferet() routine speculatively executes and
- *    speculatively does a safe-RET. But this is unsafe since it was never
- *    untrained.
- *
- * The LFENCE fixes this by ensuring step 5 is never reached speculatively.
- * Note that this LFENCE only occurs if safe-RET was actually interrupted (so
- * it's outside of the normal path).
- *
- * (The 128 below is RIP offset, used as a naked number here for ease of
- * backporting).
+ * This ensures that this interrupt returns to the original return IP without
+ * resuming the interrupted safe-RET sequence.
  */
-#define __HANDLE_INTR_SAFERET(name, pt_regs)		\
-	cmpq	$(name), 128+pt_regs;			\
-	jb	1f;					\
-	cmpq	$(name)+5, 128+pt_regs;			\
-	ja	1f;					\
-	lfence;						\
-	leaq	pt_regs, %rdi;				\
-	call	handle_interrupted_saferet;		\
-	1:
+#define __FIXUP_INTR_SAFERET(name, ptr, rip_offs, rsp_offs)	\
+	cmpq	$(name)+5, rip_offs(ptr);			\
+	ja	2f;						\
+	cmpq	$(name), rip_offs(ptr);				\
+	jb	2f;						\
+	jne	1f;						\
+	addq	$8, rsp_offs(ptr);				\
+	1:;							\
+	movq	rsp_offs(ptr), %rdx;				\
+	movq	(%rdx), %rdx;					\
+	movq	%rdx, rip_offs(ptr);				\
+	addq	$8, rsp_offs(ptr);				\
+	2:
+
 
 #ifdef __ASSEMBLY__
 
@@ -319,7 +313,7 @@
 .macro CALL_UNTRAIN_RET
 #if defined(CONFIG_MITIGATION_UNRET_ENTRY) || defined(CONFIG_MITIGATION_SRSO)
 	ALTERNATIVE_2 "", "call entry_untrain_ret", X86_FEATURE_UNRET, \
-		          "call srso_alias_untrain_ret", X86_FEATURE_SRSO_ALIAS
+			  "call srso_alias_untrain_ret", X86_FEATURE_SRSO_ALIAS
 #endif
 .endm
 
@@ -353,12 +347,25 @@
 #define UNTRAIN_RET_FROM_CALL \
 	__UNTRAIN_RET X86_FEATURE_ENTRY_IBPB, __stringify(RESET_CALL_DEPTH_FROM_CALL)
 
-.macro HANDLE_INTR_SAFERET pt_regs
+.macro FIXUP_INTR_SAFERET pt_regs
 #ifdef CONFIG_MITIGATION_SRSO
 	ALTERNATIVE_2 "", \
-	__stringify(__HANDLE_INTR_SAFERET(srso_safe_ret, \pt_regs)), X86_FEATURE_SRSO, \
-	__stringify(__HANDLE_INTR_SAFERET(srso_alias_safe_ret, \pt_regs)), X86_FEATURE_SRSO_ALIAS
+	__stringify(__FIXUP_INTR_SAFERET(srso_safe_ret, \pt_regs, RIP+8, RSP+8)), X86_FEATURE_SRSO, \
+	__stringify(__FIXUP_INTR_SAFERET(srso_alias_safe_ret, \pt_regs, RIP+8, RSP+8)), X86_FEATURE_SRSO_ALIAS
+#endif
+.endm
 
+/*
+ * Note the offsets encoding below:
+ *
+ * The IRET frame at call site in asm_exc_nmi() starts at 8(%rsp) (NMI handler
+ * users %rdx as a temp var so it pushes it on the stack on entry).
+ */
+.macro FIXUP_NMI_INTR_SAFERET fptr
+#ifdef CONFIG_MITIGATION_SRSO
+	ALTERNATIVE_2 "", \
+	__stringify(__FIXUP_INTR_SAFERET(srso_safe_ret, \fptr, RIP-RIP+8, RSP-RIP+8)), X86_FEATURE_SRSO, \
+	__stringify(__FIXUP_INTR_SAFERET(srso_alias_safe_ret, \fptr, RIP-RIP+8, RSP-RIP+8)), X86_FEATURE_SRSO_ALIAS
 #endif
 .endm
 
@@ -696,7 +703,6 @@ static __always_inline void x86_idle_clear_cpu_buffers(void)
 
 void srso_safe_ret(void);
 void srso_alias_safe_ret(void);
-void handle_interrupted_saferet(struct pt_regs *regs);
 
 #endif /* __ASSEMBLY__ */
 
diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 9a0abeaccd6ff..12544fdcadd6a 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -3523,42 +3523,3 @@ void __warn_thunk(void)
 {
 	WARN_ONCE(1, "Unpatched return thunk in use. This should not happen!\n");
 }
-
-#ifdef CONFIG_MITIGATION_SRSO
-/*
- * Called during exception/interrupt entry if interrupted during the
- * safe-RET sequence.  The safe-RET sequence consists of 3 instructions:
- *
- *	CALL
- *	LEA 8(%RSP), %RSP
- *	RET
- *
- * An interrupt after the CALL or after the LEA could potentially lead
- * to branch predictor poisoning and results in the sequence not being
- * able to be safely resumed.
- *
- * Therefore, modify the regs state as if the remaining part of the
- * safe-RET sequence executed so the interrupt returns back to the
- * desired return target, instead of the to the safe-RET sequence.
- */
-void noinstr handle_interrupted_saferet(struct pt_regs *regs)
-{
-	unsigned long rip = regs->ip;
-
-	if (rip == (unsigned long) srso_safe_ret ||
-	    rip == (unsigned long) srso_alias_safe_ret) {
-	    /* Modify stack pointer as if LEA executed: */
-	    regs->sp += 8;
-	}
-
-	/*
-	 * Adjust registers as if RET executed:
-	 *
-	 * 1. Read the return address off the stack and into rIP:
-	 */
-	regs->ip = *(unsigned long *)(regs->sp);
-
-	/* 2. Pop rIP off the stack: */
-	regs->sp += 8;
-}
-#endif /* CONFIG_MITIGATION_SRSO */
diff --git a/arch/x86/lib/retpoline.S b/arch/x86/lib/retpoline.S
index bc66ce29ccc8b..127ef093c7f4a 100644
--- a/arch/x86/lib/retpoline.S
+++ b/arch/x86/lib/retpoline.S
@@ -171,13 +171,13 @@ SYM_CODE_START_NOALIGN(srso_alias_safe_ret)
 
 	/*
 	 * Tell objtool that those are not function pointers referenced by
-	 * __HANDLE_INTR_SAFERET(). Below too.
+	 * FIXUP_[NMI_]INTR_SAFERET(). Below too.
 	 */
 	ANNOTATE_NOENDBR
 
 	/*
 	 * Safe-RET sequence. If you need to change it, adjust
-	 * handle_interrupted_saferet() too.
+	 * FIXUP_[NMI_]INTR_SAFERET() too.
 	 */
 	lea 8(%_ASM_SP), %_ASM_SP
 	UNWIND_HINT_FUNC
@@ -222,7 +222,7 @@ SYM_CODE_START_LOCAL_NOALIGN(srso_untrain_ret)
 SYM_INNER_LABEL(srso_safe_ret, SYM_L_GLOBAL)
 	/*
 	 * Safe-RET sequence. If you need to change it, adjust
-	 * handle_interrupted_saferet() too.
+	 * FIXUP_[NMI_]INTR_SAFERET() too.
 	 */
 	lea 8(%_ASM_SP), %_ASM_SP
 	ret
-- 
2.53.0


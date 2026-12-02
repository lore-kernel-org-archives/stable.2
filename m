Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221380;
	b=cQC/Q2GKzmY+5CyTt9J6ZnZrh8qxICtzX0P4GFXKXzHyR0uvkfdakOLSAmOBLLMadRDx
	 LXbezI2aSGeV+bcVfaRqvJb9GD/trJ8UToJuzzVRY6TYNRU2SZrv9Rj7Wmj+NfcJWRZrt
	 /84oHEKZHu0PHAH7Vlj7sJfczhvPFpOyf78OXoUhAgykHL5rasb53SPsCW+OjgB1Oodfu
	 tMa1rr8IhgykjiadJuvnpXzG7QDEQ8YUhX1szYee+618aFYElUIsHcdMhMieN7rTgX5X5
	 7lzm8jsQbEbnWkNXqovuhsr3WzXCsBIWv5zR6DC9qWM+e28RqaD4LUJxjBJMmLdgVbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221380;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LEQ0+87chJ4g4Ks1jCrLsr92UonV9Pvsy2mrAwKISkE=;
	b=iHUa/8b6WIxCGJ/HKyPexoAFk+stUatSxlK0Rim6kT7ZlF+B8F0wiSfmKQ49DPGd19rd
	 pod7oGGhbQJ24gqiwQMrsgnMZrRgIOeSfZHZDpJnil+X+v9hCQxtPCteiYyhkhaJFCX6k
	 gED8BfxPB0/NXuxyCBUZeTNbg/TDixC7EZsyqJfREWGCBYELBsXQsjAYZgQlbD4ZXqvt9
	 Fp11aiCS+/ZnOF79q8PfXF0xaYAiV+PU8Hux0RbEQeduioo+XYaKzaeA+5hH1yhsa6SaO
	 n3AbhWVXwJNI/mOJfyEKlQTF4LQYW9plg7uiA0K8IsIyli1a8AeVtXBx4ULjKqZOO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wgHzrjuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCD8606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wgHzrjuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5871F00896;
	Wed,  2 Dec 2026 14:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221380;
	bh=LEQ0+87chJ4g4Ks1jCrLsr92UonV9Pvsy2mrAwKISkE=;
	h=Subject:To:Cc:From:Date;
	b=wgHzrjuRbnSWzNdXJN9uSZFCvlUtTenz6xrlO4vkkGGduPoFyibjJsLhlnXcQFvVk
	 Jy/1vFFbYznE+Ux82yMiGEVcq4dJYNLqin69+BxKAWofpVKB7/xKNXn4BkDmxKhaLH
	 Ky16gsVoN2X8meEAe5G6j8b/gXJewEZvxIiuuyyo=
Subject: FAILED: patch "[PATCH] s390/syscall: Set -ENOSYS return value before calling" failed to apply to 6.12-stable tree
To: hca@linux.ibm.com,agordeev@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:43:00 +0100
Message-ID: <2026120200-smartness-reporter-4901@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x f3ebe20a4898708bd9617b7eeea0c8c4f66724cb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120200-smartness-reporter-4901@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f3ebe20a4898708bd9617b7eeea0c8c4f66724cb Mon Sep 17 00:00:00 2001
From: Heiko Carstens <hca@linux.ibm.com>
Date: Wed, 21 Oct 2026 10:56:43 +0200
Subject: [PATCH] s390/syscall: Set -ENOSYS return value before calling
 syscall_enter_from_user_mode_work()

On s390 gpr2 contains both the system call return value and the system call
number. With [1] it is expected to set gpr2 to -ENOSYS before calling
syscall_enter_from_user_mode_work(), so that a skipped system call has a
defined default return value, and not the system call number like today.

To make that work and stay compatible with existing ptrace users, replace
PIF_SYSCALL_RET_SET with PIF_SYSCALL_ENTRY. PIF_SYSCALL_ENTRY is set before
syscall_enter_from_user_mode_work() is called and indicates that reads and
writes to gpr2 via PTRACE_PEEKUSR, PTRACE_POKEUSR, PTRACE_GETREGSET, and
PTRACE_SETREGSET are redirected to regs->int_code, which contains the
system call number. gpr2, which contains the system call return value, can
only be changed via syscall_set_return_value() (e.g. seccomp).

After syscall_enter_from_user_mode_work() returns, PIF_SYSCALL_ENTRY is
cleared and the code behaves as before.

PIF_SYSCALL_RET_SET was introduced with [2]. The flag was set by
syscall_set_return_value() and allowed seccomp to skip syscalls
and inject a return value despite the gpr2 aliasing.

Kernel seccomp and ptrace selftests, as well as strace selftests, show no
difference with and without this change.

[1] 05c033db7e9a ("entry, treewide: Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
[2] 56e62a737028 ("s390: convert to generic entry")

Fixes: 05c033db7e9a ("entry, treewide: Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
Cc: stable@vger.kernel.org
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>

diff --git a/arch/s390/include/asm/ptrace.h b/arch/s390/include/asm/ptrace.h
index 3e56ef8c268b..d8f3a2dbe689 100644
--- a/arch/s390/include/asm/ptrace.h
+++ b/arch/s390/include/asm/ptrace.h
@@ -15,14 +15,14 @@
 
 #define PIF_SYSCALL			0	/* inside a system call */
 #define PIF_PSW_ADDR_ADJUSTED		1	/* psw address has been adjusted */
-#define PIF_SYSCALL_RET_SET		2	/* return value was set via ptrace */
+#define PIF_SYSCALL_ENTRY		2	/* ptrace gpr2 access redirected to syscall nr */
 #define PIF_FTRACE_FULL_REGS		3	/* all register contents valid (ftrace) */
 #define PIF_WARN_TRAP_SKIPPED		4	/* __WARN_trap() was skipped */
 #define PIF_PGM_CHECK			5	/* inside a program check */
 
 #define _PIF_SYSCALL			BIT(PIF_SYSCALL)
 #define _PIF_ADDR_PSW_ADJUSTED		BIT(PIF_PSW_ADDR_ADJUSTED)
-#define _PIF_SYSCALL_RET_SET		BIT(PIF_SYSCALL_RET_SET)
+#define _PIF_SYSCALL_ENTRY		BIT(PIF_SYSCALL_ENTRY)
 #define _PIF_FTRACE_FULL_REGS		BIT(PIF_FTRACE_FULL_REGS)
 #define _PIF_WARN_TRAP_SKIPPED		BIT(PIF_WARN_TRAP_SKIPPED)
 #define _PIF_PGM_CHECK			BIT(PIF_PGM_CHECK)
diff --git a/arch/s390/include/asm/syscall.h b/arch/s390/include/asm/syscall.h
index 5f310caad1fc..47f66202977f 100644
--- a/arch/s390/include/asm/syscall.h
+++ b/arch/s390/include/asm/syscall.h
@@ -59,7 +59,6 @@ static inline void syscall_set_return_value(struct task_struct *task,
 					    struct pt_regs *regs,
 					    int error, long val)
 {
-	set_pt_regs_flag(regs, PIF_SYSCALL_RET_SET);
 	regs->gprs[2] = error ? error : val;
 }
 
diff --git a/arch/s390/kernel/ptrace.c b/arch/s390/kernel/ptrace.c
index 5202f9a2d939..577fb2c3d5a8 100644
--- a/arch/s390/kernel/ptrace.c
+++ b/arch/s390/kernel/ptrace.c
@@ -204,15 +204,24 @@ static unsigned long __peek_user(struct task_struct *child, addr_t addr)
 	addr_t offset, tmp;
 
 	if (addr < offsetof(struct user, regs.acrs)) {
-		/*
-		 * psw and gprs are stored on the stack
-		 */
-		tmp = *(addr_t *)((addr_t) &task_pt_regs(child)->psw + addr);
+		struct pt_regs *regs = task_pt_regs(child);
+
+		/* psw and gprs are on the stack. */
+		tmp = *(addr_t *)((addr_t)&regs->psw + addr);
 		if (addr == offsetof(struct user, regs.psw.mask)) {
 			/* Return a clean psw mask. */
 			tmp &= PSW_MASK_USER | PSW_MASK_RI;
 			tmp |= PSW_USER_BITS;
 		}
+		/*
+		 * During system call entry gpr2 contains the return
+		 * value. Redirect reads of gpr2 to int_code so that
+		 * readers see the system call number.
+		 */
+		if (addr == offsetof(struct user, regs.gprs[2])) {
+			if (test_pt_regs_flag(regs, PIF_SYSCALL_ENTRY))
+				tmp = syscall_get_nr(child, regs);
+		}
 
 	} else if (addr < offsetof(struct user, regs.orig_gpr2)) {
 		/*
@@ -347,8 +356,17 @@ static int __poke_user(struct task_struct *child, addr_t addr, addr_t data)
 		}
 
 		if (addr == offsetof(struct user, regs.gprs[2])) {
-			if (test_pt_regs_flag(regs, PIF_SYSCALL))
+			if (test_pt_regs_flag(regs, PIF_SYSCALL_ENTRY)) {
+				/*
+				 * System call entry path: only change system
+				 * call number in int_code, but leave gpr2
+				 * alone, which contains the return value.
+				 */
 				syscall_set_nr(child, regs, data);
+				return 0;
+			} else if (test_pt_regs_flag(regs, PIF_SYSCALL)) {
+				syscall_set_nr(child, regs, data);
+			}
 		}
 		*(addr_t *)((addr_t) &regs->psw + addr) = data;
 	} else if (addr < offsetof(struct user, regs.orig_gpr2)) {
diff --git a/arch/s390/kernel/syscall.c b/arch/s390/kernel/syscall.c
index bcc0b76bd868..a94bfcef2e8c 100644
--- a/arch/s390/kernel/syscall.c
+++ b/arch/s390/kernel/syscall.c
@@ -117,24 +117,22 @@ void noinstr __do_syscall(struct pt_regs *regs, unsigned long flags)
 		regs->int_code &= ~0xffffUL;
 		regs->int_code |= nr;
 	}
-	regs->gprs[2] = nr;
 	if (nr == __NR_restart_syscall && !(current->restart_block.arch_data & 1)) {
 		regs->psw.addr = current->restart_block.arch_data;
 		current->restart_block.arch_data = 1;
 	}
-
-	permit = syscall_enter_from_user_mode_work(regs, &nr);
-
 	/*
-	 * In the s390 ptrace ABI, both the syscall number and the return value
-	 * use gpr2. However, userspace puts the syscall number either in the
-	 * svc instruction itself, or uses gpr1. To make at least skipping syscalls
-	 * work, the ptrace code sets PIF_SYSCALL_RET_SET, which is checked here
-	 * and if set, the syscall will be skipped.
+	 * gpr2 is the return value register. Set it to -ENOSYS so that a
+	 * skipped system call gets a defined default return value.
+	 * Set PIF_SYSCALL_ENTRY so that ptrace reads and writes to gpr2
+	 * are redirected to the system call number in int_code.
 	 */
-	if (unlikely(test_and_clear_pt_regs_flag(regs, PIF_SYSCALL_RET_SET) || !permit))
+	syscall_set_return_value(current, regs, -ENOSYS, 0);
+	set_pt_regs_flag(regs, PIF_SYSCALL_ENTRY);
+	permit = syscall_enter_from_user_mode_work(regs, &nr);
+	clear_pt_regs_flag(regs, PIF_SYSCALL_ENTRY);
+	if (unlikely(!permit))
 		goto out;
-	regs->gprs[2] = -ENOSYS;
 	if (likely(nr < NR_syscalls)) {
 		nr = array_index_nospec(nr, NR_syscalls);
 		regs->gprs[2] = sys_call_table[nr](regs);


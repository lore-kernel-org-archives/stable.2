Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029719;
	b=UuFWehP2XBOArXoJywfSTbKvRBoXJrdAL7/vf/qw6pGmYLKWoJV+7zUPMy1rSwaZFjRE
	 S+5gOmIb1rGxhDFcmjagb4eRyjD6Uxkn+lKhYnI7ziTzh6oWh0egJEScegUaE/8H6m+gr
	 EJqoAhbFczbwUQKDJJF3Sk9XZEYd2+1NZGXy57YXcLAFLEEzS0A+x3dm6ltYRURMdryUw
	 /dX633aAoRaI+vgfojrHYQHaicEFBd456DlNbnm3oXFYkm7dNNkMYRUDeligeNtz2dxFK
	 PVkzDjLnZgSlEWLb7as/ICLdl1YSBg6FAWh56xizlaB6fAdH6lnDVZ1aUvDE6kb3SNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lQ7ZgPQ3KzC0Uyzd1X/VgIn2t5ptnFSSvADvUbWQnzM=;
	b=GxWxBzr9dmiBAyotMUApRSmEPAzkIPIZ35qeqUh845ObnmcsF/R9m08k6H+KA8RjBzId
	 oXfUsP7yf01TOOTqEMEOhGxKBJU0agS0h3XGrMtQaHZKPYRLG37eIx6fek5mdvZgcJcxc
	 zvoaN7h8Qk0FZjDg0NcFc+Wox8jf8iQSljZdy4TQSJ0TUJE6imRy1i8Ys/q3lOGJ0RKJb
	 zN76VjDbX8bb3SqIugg/8qkD9bVBeNAkY0wLO5cyEAKbdJjvb0TCdjywBafF1x7Ri88xf
	 w6L3Z3FhgVRvrDTRw0qqB7LlcRc+I9Isk64/w64l3xZyK9AhXBDYWrEG1BdcOGmoyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQmmhnNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B64B606A338;
	Wed, 23 Dec 2026 12:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQmmhnNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C791F000DA;
	Wed, 23 Dec 2026 12:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029718;
	bh=lQ7ZgPQ3KzC0Uyzd1X/VgIn2t5ptnFSSvADvUbWQnzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mQmmhnNlECzePAZEz3ys9pJwCrkWqYLCy5+WaKV1wEAbRrOc3VZ1legOO6Apn2Rq5
	 kkjyAtW3XGnvuhHaQ5BlLIsOm5xKxHFnRwMA8jjoeHw8LR1Ku3dYwiJgJ5TReWJaNB
	 6JYq6dr3FYWn3RlJm8ImRCv2hoUm3yRkwx2O6U9v4RzFSQtMm+JOuwd76OhoDKzBc1
	 yj04GHFr9mJnwC+BWYakm3t8Dy/KVbcJMF4GP9742HojkldFC50n5MD2FEHcw3hqfi
	 etRPNRM56Yr7ty1ixwCNa0FnHm8j5B4TsfV72PFxfdR/s868jFRB2oJJKqquPPl2TS
	 sJwZu9alH1h6w==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] MIPS: Keep emulated FP condition codes in the R6 FPU context
Date: Wed, 23 Dec 2026 13:41:52 +0100
Message-ID: <20261223124153.31917-2-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223124153.31917-1-kaloz@kernel.org>
References: <20261223124153.31917-1-kaloz@kernel.org>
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

The R6 FCSR has no condition codes. When the R2-to-R6 emulator runs a
pre-R6 c.cond.fmt, the result lives only in thread.fpu.fcr31, and the
next FPU context save overwrites it with the FCSR. An emulated bc1t or
bc1f after that reads a cleared condition and branches the wrong way;
busybox sleep under mipsr2emu sleeps forever.

With the emulator enabled, keep these bits when saving the FCSR and
leave them out when restoring it, as Release 6 reserves them.

Fixes: b0a668fb2038 ("MIPS: kernel: mips-r2-to-r6-emul: Add R2 emulator for MIPS R6")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/asmmacro.h      | 17 +++++++++++++++++
 arch/mips/include/asm/fpu.h           | 18 +++++++++++++++++-
 arch/mips/kernel/mips-r2-to-r6-emul.c |  2 ++
 arch/mips/kernel/traps.c              |  3 ++-
 4 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/arch/mips/include/asm/asmmacro.h b/arch/mips/include/asm/asmmacro.h
index 18c2ae58cdf3..09c58e556974 100644
--- a/arch/mips/include/asm/asmmacro.h
+++ b/arch/mips/include/asm/asmmacro.h
@@ -101,6 +101,18 @@
 	sdc1	$f26, THREAD_FPR26(\thread)
 	sdc1	$f28, THREAD_FPR28(\thread)
 	sdc1	$f30, THREAD_FPR30(\thread)
+#ifdef CONFIG_MIPSR2_TO_R6_EMULATOR
+	/* Keep the emulated condition codes, see fpu_emu_cond_mask() */
+	.set	noat
+	lw	$1, mipsr2_emulation
+	beqz	$1, 8f
+	lw	$1, THREAD_FCR31(\thread)
+	srl	$1, $1, FPU_CSR_COND_S
+	ins	\tmp, $1, FPU_CSR_COND_S, 1
+	srl	$1, $1, FPU_CSR_CONDX_S - FPU_CSR_COND_S
+	ins	\tmp, $1, FPU_CSR_CONDX_S, 7
+8:
+#endif
 	sw	\tmp, THREAD_FCR31(\thread)
 	.set	pop
 	.endm
@@ -144,6 +156,11 @@
 	.set	push
 	.set	hardfloat
 	lw	\tmp, THREAD_FCR31(\thread)
+#ifdef CONFIG_MIPSR2_TO_R6_EMULATOR
+	/* Leave out the emulated condition codes, see fpu_emu_cond_mask() */
+	ins	\tmp, zero, FPU_CSR_COND_S, 1
+	ins	\tmp, zero, FPU_CSR_CONDX_S, 7
+#endif
 	ldc1	$f0,  THREAD_FPR0(\thread)
 	ldc1	$f2,  THREAD_FPR2(\thread)
 	ldc1	$f4,  THREAD_FPR4(\thread)
diff --git a/arch/mips/include/asm/fpu.h b/arch/mips/include/asm/fpu.h
index bc5ac9887d09..72f30b14ea44 100644
--- a/arch/mips/include/asm/fpu.h
+++ b/arch/mips/include/asm/fpu.h
@@ -16,6 +16,7 @@
 #include <asm/cpu.h>
 #include <asm/cpu-features.h>
 #include <asm/fpu_emulator.h>
+#include <asm/mips-r2-to-r6-emul.h>
 #include <asm/hazards.h>
 #include <asm/ptrace.h>
 #include <asm/processor.h>
@@ -176,13 +177,28 @@ static inline int own_fpu(int restore)
 	return ret;
 }
 
+/*
+ * The R6 FCSR has no condition codes, so the R2-to-R6 emulator keeps those of
+ * emulated FP compares in thread.fpu.fcr31 alone. With the emulator enabled,
+ * a save of the FCSR must preserve them there and a write to the FCSR must
+ * leave them out.
+ */
+static inline u32 fpu_emu_cond_mask(void)
+{
+	return IS_ENABLED(CONFIG_MIPSR2_TO_R6_EMULATOR) && mipsr2_emulation ?
+		FPU_CSR_COND | FPU_CSR_CONDX : 0;
+}
+
 static inline void lose_fpu_inatomic(int save, struct task_struct *tsk)
 {
 	if (is_msa_enabled()) {
 		if (save) {
+			u32 cond = fpu_emu_cond_mask();
+
 			save_msa(tsk);
 			tsk->thread.fpu.fcr31 =
-					read_32bit_cp1_register(CP1_STATUS);
+				(read_32bit_cp1_register(CP1_STATUS) & ~cond) |
+				(tsk->thread.fpu.fcr31 & cond);
 		}
 		disable_msa();
 		clear_tsk_thread_flag(tsk, TIF_USEDMSA);
diff --git a/arch/mips/kernel/mips-r2-to-r6-emul.c b/arch/mips/kernel/mips-r2-to-r6-emul.c
index 750fe569862b..a1b63f3c1c63 100644
--- a/arch/mips/kernel/mips-r2-to-r6-emul.c
+++ b/arch/mips/kernel/mips-r2-to-r6-emul.c
@@ -13,6 +13,7 @@
 #include <linux/bug.h>
 #include <linux/compiler.h>
 #include <linux/debugfs.h>
+#include <linux/export.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/ptrace.h>
@@ -57,6 +58,7 @@ extern const unsigned int fpucondbit[8];
 #define MIPS_R2_EMUL_TOTAL_PASS	10
 
 int mipsr2_emulation = 0;
+EXPORT_SYMBOL_GPL(mipsr2_emulation);
 
 static int __init mipsr2emu_enable(char *s)
 {
diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
index 8ec1e185b35c..b26bf14f97b1 100644
--- a/arch/mips/kernel/traps.c
+++ b/arch/mips/kernel/traps.c
@@ -1383,7 +1383,8 @@ static int enable_restore_fp_context(int msa)
 		/* Restore the scalar FP control & status register */
 		if (!was_fpu_owner)
 			write_32bit_cp1_register(CP1_STATUS,
-						 current->thread.fpu.fcr31);
+						 current->thread.fpu.fcr31 &
+						 ~fpu_emu_cond_mask());
 	}
 
 out:
-- 
2.47.3


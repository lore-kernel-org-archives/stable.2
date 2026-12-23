Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047111;
	b=mEC+2e9OEo0JTnwjBlV7WEidQutJH/nmdHQuGRGZDlIhDOU+QP6UNOnc4/ugiqEk7tFC
	 3WJXeDShkBdOYh6x+SMGFf4ePe2xajWjIh5MLqINm+HYcPU51T7JNbspVpNEV6OAKdObS
	 XQrOM/HjrAkZferLSxxwlXE9lfiNxPDOTb+7pOnD0SAfReaxMPC9lBpaOkPkHOywdzy0N
	 jQaoDWoMzH+B/zTO6Vm/0BtRblv/m9agXrLkLZgYXzNm9vk13JhTkYwQm1/XHmuztxclr
	 8Bob21gWlGgBZnjV8I06bDu2Hioy8aaA4OEfpVjVjC5KqHTJul/zdyUFMP7jQIXAwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z5sgOzg/sk9JJoj0Tvb2xB++UDU3fOYfjsTWPolqOEk=;
	b=42oLbrsFgyaucRVpkcdifrDj80Ez3IIBl1RELCDpuD4QUi/Jiivrb5zVZfWVvQOqFeGw
	 T75CEWJ9sGDJWgGoqXYjNwFIEK89YUL9ifG5NcA2sqG97GpEnB0ooS7Khwk7mIgmC6/PB
	 kU8OCVtouMjhTOLz2tDsGu3rOySa4B7DAgZqB00syDXCGY4u/gzrh1roL6UVPRiiqvH8z
	 d9dAQVt3PjDBFrpYsM4326GIsSLnlzYk/0DBTwRNZXWrH1t1yuGrox9rr1WIJyey0FAAd
	 HULNhDJ1tkV6zc9llC5qrGLclOPy3vbdSigI8pcUuH11RnI0dJ3z2Po29RmPCtHnmmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8g1IRgE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEFB606A31A;
	Wed, 23 Dec 2026 17:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8g1IRgE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130831F000DA;
	Wed, 23 Dec 2026 17:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047111;
	bh=Z5sgOzg/sk9JJoj0Tvb2xB++UDU3fOYfjsTWPolqOEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S8g1IRgEFmdTPDvUxJwC0rM32xS3E3XFqtJI/UpMvTCE7Rwk+oJnmtXBwvINuYYI9
	 YaNAaViv/ihiJADn5DGQ3mftvNt8u557xW+p/PVOVtYl1kM22T1hp2iOi6uY/jwAA9
	 zPyd8w3IG0ry1horpaUVX6fqT1rnVFmHhSIgtPGML4is+a933ZruV3GBZU2W5njYte
	 awVh3hB5NpyONllt0uvTuSRGo3I24dKyBzknu9mfICmAiqhVS9Wj5TT+zEJIj+6dz/
	 vPdWBd2UAQZU44Kwhdsy5RZduonAdWbb/bTVXZkU4hYsl3ArMJJQoSgaExeut68jRv
	 N4bthwTVopIxw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 1/2] MIPS: Keep emulated FP condition codes in the R6 FPU context
Date: Wed, 23 Dec 2026 18:31:45 +0100
Message-ID: <20261223173146.9669-2-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223173146.9669-1-kaloz@kernel.org>
References: <20261223173146.9669-1-kaloz@kernel.org>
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
 arch/mips/include/asm/fpu.h           | 19 ++++++++++++++++++-
 arch/mips/kernel/mips-r2-to-r6-emul.c |  2 ++
 arch/mips/kernel/traps.c              |  3 ++-
 4 files changed, 39 insertions(+), 2 deletions(-)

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
index bc5ac9887d09..9a705d64ee7f 100644
--- a/arch/mips/include/asm/fpu.h
+++ b/arch/mips/include/asm/fpu.h
@@ -42,6 +42,8 @@ enum fpu_mode {
 
 #ifdef CONFIG_MIPS_FP_SUPPORT
 
+#include <asm/mips-r2-to-r6-emul.h>
+
 extern void _save_fp(struct task_struct *);
 extern void _restore_fp(struct task_struct *);
 
@@ -176,13 +178,28 @@ static inline int own_fpu(int restore)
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047112;
	b=HZG2uJ/o6cGQOdNWKNRJTrwZ5lqpA35cdc/KdplqZvecvwJg3r0GPKNaGAKnVbT3W8qw
	 xNNOGLqUZ8UuVSL0EPBXkUAIoTg8l8XD9yG2dzhqqp1WFSzuYEGmrzqgB6USO9S1x8bUG
	 D8Zo11KhAIP5QGuCU/6pNU+Ij5mttzNq1OBXdKGDDSlHtxfZtOBMiuV5DJYWw3OFcVIOH
	 cHbDLrUKXUR4LAuEOpzDMGe31AZ66PfXoOWNleV2fji8f0RtvbuL85lSubhz+dxLjgNG1
	 42ytpJw2exIvtpFH11Fvn58uOWxgTUKJHMJfSfwXcfq3FDPtkEH/PcMKlOEnpNnoCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GjVm1IeRBafZ9r1bdJ0jd1YwckU9OyXHz7fp2FsRmNE=;
	b=fHavr52A5K9icxNwpDpwV92cUujqZrvH8Bis+2ZH+2Zal1GPk3EfuWEJl87h6sESX5tc
	 TssUf16djmWGHOwRjXDbNzEnAfY6evBAUsKlBtS7epzbiXKIpzKwTK11Lj/tV9mo7AffO
	 Ap2XqKUjXEb6weG2MrI1HREFFvE28h+atfNRqve2p+HN0mHBUslewST3sW3M40/PFsyFW
	 ymR9C7fRXyRBvFLrFHKhJlFqvobXxZgDI0ODh2DoYQdIGyA1VoIvi1Qatl3cAChwdzLUu
	 91rtFaf3L+POoVwlFPnadDHlPh/2a/TXAEkBHPcEmIR2l/NVMS7VHt9nLE+8UtESD0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTWINyfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD48A606A31A;
	Wed, 23 Dec 2026 17:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTWINyfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878891F000D9;
	Wed, 23 Dec 2026 17:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047112;
	bh=GjVm1IeRBafZ9r1bdJ0jd1YwckU9OyXHz7fp2FsRmNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dTWINyfJr2yUUnvPhaPeTR6kHoBJ08waDvuSzmOr/oD3W8Wp3M0CqYeRTbNLGBQdK
	 PUur2fTJzY1T4TV6BxIAELoelebVKQgq5N3W8A7XHKLhmSx+yZmqCI/eYUCis52cTI
	 bJNoqPpZv8fHKbEwg2Du38/l/AxpFyZncczESPAd8kNnc95FUbWPZGZZsYKn0iOua7
	 vbCZRgJW+KbrroZUTL8g223n5eEhQnysU6Nimw5Ei45UvFzZfJsiKCbgai5bjmeQrN
	 ORNiov19iyOHxRPLmvWf2afgP5l+nQ4FarsW5PMcz5TUmCN9b889aWIf7WcuYyQT93
	 +1ZnId1ohSM7A==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 2/2] MIPS: signal: Keep emulated FP condition codes across signals on R6
Date: Wed, 23 Dec 2026 18:31:46 +0100
Message-ID: <20261223173146.9669-3-kaloz@kernel.org>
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

On R6 the condition codes of emulated pre-R6 FP compares exist only in
thread.fpu.fcr31. A signal frame saved from the FPU has them cleared,
and sigreturn into the FPU leaves the signal handler's condition codes
in thread.fpu.fcr31, so an emulated bc1t or bc1f after the handler
reads the wrong condition.

Save and restore the FP context through the kernel copy when the
R2-to-R6 emulator is enabled, as is already done for EVA, so that
sc_fpc_csr carries the condition codes as it does on pre-R6 CPUs.

Fixes: b0a668fb2038 ("MIPS: kernel: mips-r2-to-r6-emul: Add R2 emulator for MIPS R6")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/kernel/signal.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/arch/mips/kernel/signal.c b/arch/mips/kernel/signal.c
index 4a10f18a8806..5e606b71e584 100644
--- a/arch/mips/kernel/signal.c
+++ b/arch/mips/kernel/signal.c
@@ -37,6 +37,7 @@
 #include <asm/cpu-features.h>
 #include <asm/dsp.h>
 #include <asm/inst.h>
+#include <asm/mips-r2-to-r6-emul.h>
 #include <asm/msa.h>
 #include <asm/syscalls.h>
 
@@ -341,10 +342,12 @@ int protected_save_fp_context(void __user *sc)
 		used |= USED_HYBRID_FPRS;
 
 	/*
-	 * EVA does not have userland equivalents of ldc1 or sdc1, so
-	 * save to the kernel FP context & copy that to userland below.
+	 * EVA does not have userland equivalents of ldc1 or sdc1, and the
+	 * R6 FCSR lacks the condition codes emulated for pre-R6 code, so save
+	 * to the kernel FP context & copy that to userland below.
 	 */
-	if (IS_ENABLED(CONFIG_EVA))
+	if (IS_ENABLED(CONFIG_EVA) ||
+	    (IS_ENABLED(CONFIG_MIPSR2_TO_R6_EMULATOR) && mipsr2_emulation))
 		lose_fpu(1);
 
 	while (1) {
@@ -403,11 +406,13 @@ int protected_restore_fp_context(void __user *sc)
 		return err;
 
 	/*
-	 * EVA does not have userland equivalents of ldc1 or sdc1, so we
-	 * disable the FPU here such that the code below simply copies to
-	 * the kernel FP context.
+	 * EVA does not have userland equivalents of ldc1 or sdc1, and the
+	 * R6 FCSR cannot hold the condition codes emulated for pre-R6 code,
+	 * so we disable the FPU here such that the code below simply copies
+	 * to the kernel FP context.
 	 */
-	if (IS_ENABLED(CONFIG_EVA))
+	if (IS_ENABLED(CONFIG_EVA) ||
+	    (IS_ENABLED(CONFIG_MIPSR2_TO_R6_EMULATOR) && mipsr2_emulation))
 		lose_fpu(0);
 
 	while (1) {
-- 
2.47.3


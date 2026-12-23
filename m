Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029720;
	b=m/RjvF+8ptE66DkEzuaLjA/IebOxB0GPzaV60+PtLZwnblSSPdKve8h5GAJQJncdPXu7
	 45+p+a8Bts7G7LBh4/+9EHIxObMm09wWwIZtBXKppndCS2MSufO48IvdOna5XGZUTU860
	 tcZfCKHamt4cHOonsK6v2d2ea2CRQgOa48t23V4MIBmGCobuvy+3qeRMZBiOBdMojGzFN
	 i7ycG6xwIhmhF9zefgiYD/HDSvO8Lq8JpOhhv0zamjZ4lORanLzjP5c35oB6SUAbBEfqS
	 SdjuFxIkbuCtT0xKEp3cGMvcOuP78rqpMYZYEyHeG0GW9P1luTtEUn2o+HCCHx6PCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GjVm1IeRBafZ9r1bdJ0jd1YwckU9OyXHz7fp2FsRmNE=;
	b=Rk1/+aE8ho3MATmfD6Cc8u5t33lRmiqmdAreGdgQSAtiHg/Fc5/tjIz9NcTEHngCbWGQ
	 kwYYbxf9FDgfixYwODIid+l4m6tTweu/dm4UTwv7Tx1EaZXfSdRZTP8MgVCRrl+N3Tg7A
	 1fxMddUFxseQb69mN9mpsHzPn5jOg7C/EGFx4/96TdX/tnVV4diymBE5E7vw0kIVJ8Cik
	 tGIlhQf4gSC/BwaCWN/PjeznIpA+R0zLfx111d8DNV77Iy07XtldVyrLdQM26smNlJhVu
	 nsGcpgkcJ06tVCzmCvJfnAst60IqWR5hUjIBxB7VmoADeyohuRWGRcR5K5+zWKhj+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gve28hT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B6A606A31F;
	Wed, 23 Dec 2026 12:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gve28hT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679161F000DB;
	Wed, 23 Dec 2026 12:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029720;
	bh=GjVm1IeRBafZ9r1bdJ0jd1YwckU9OyXHz7fp2FsRmNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gve28hT97Xqyl7Z+CYECIpxb/dX0VJCsjw4SjsON6HoRkGMZ5m/lp0a5uGf995JZN
	 A0R3R4phSu2bB8MFQI5SWmG74ryDX7qzxBjeioGdGpNC9n0Mya9Dv0TKwI0IhlutEc
	 hk1J4soOvOiRFViBj0AXoeyke8GpW8UlCOQinEKyrTO28ELa+xaGga3DF6urHgd6hZ
	 u50LOyAfGC1HBOBOB0eSkcW0qDd9yUQEaDppvs1fYxYFT0bKuVyE/yy1S3ugm0LLuY
	 ed27E5EOe0XNtUlKDriTlqxrn89bd6ApBCUqrOwYwp+JJSomp8m/wmgIIkrVRzHI3K
	 mXoIpjdYfR+VQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] MIPS: signal: Keep emulated FP condition codes across signals on R6
Date: Wed, 23 Dec 2026 13:41:53 +0100
Message-ID: <20261223124153.31917-3-kaloz@kernel.org>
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


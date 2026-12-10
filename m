Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896667;
	b=XHybLJpCV9HQsz/EgwCOZZdTYT7y3Lr4rjROEoiaL8SaonHB2O65cZ4VYpABHFKG0ht9
	 Y2x9CvtR7NNR7w94HKIioZmi+LXO5pwzlEJD0VkdQE1m+3w6dUzixngdxx0PR5CrxDikM
	 wySqDBiU+9FK3BauLbBfapd+qTEgoW1UszKlWENQ/KnEeYK9jrigjDdklhJrvRMHWhldy
	 cEa8p82NZyigwQKPKD5bKdgnIYkOLCF1wL+eft29l/rW8RYxPzL/24SkJdwhFoNtw4lP/
	 dWa4ZE8e0VHveXyYsAVsyb5o/feVT41IAKxfE4BCktzjJVMYX3hlI5l25SFTBHMehKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896667;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vA/AxJnirvdhH3eS6yumkMUKVumF5xDnukN004YVZp8=;
	b=1cr+2ipp0eoUL2mPiLBIsgfiN6X6gkxZ4+jbRjTk/DvgJO3fvuPybO0+YQeWiNS9DnBh
	 ekVVC+fW/4tO2qbiphhLELmJjaWzXrfOF334DWowRMngOzwdgzpO67FSwF1xCbWQmeB1W
	 UdMuOfFpbB8TVzgYV1FNOAsox7dgId/nbqCbcPIGjU2bZwVrAEAfaQbU83/j72xoZm2Fh
	 KIBOyW+HHigzscACbcHGD+BewaSIrR9JEHkhOK56J+XKzJFH4VLYanqvEyuv2c+wgG6sH
	 XIoxUplnIYjv3ohrX5LbnETiGpnJaqSdtT3tD2yTtqD15yxqL7VhSki20CuMbTi1COA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Z/45E2q+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7403F606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z/45E2q+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAB8E1F00936;
	Thu, 10 Dec 2026 09:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896667;
	bh=vA/AxJnirvdhH3eS6yumkMUKVumF5xDnukN004YVZp8=;
	h=Subject:To:Cc:From:Date;
	b=Z/45E2q+UCLlWy5Qe5q6tjonGaKHBHb+3ZMKUQSBdi9px8bzHNDWy689Uhk2gTs3Y
	 jk2oZY9ifzTzle3K0rxSULjW3Wk16vO5bfvV2ArTFLyEGZEIpQFvgQg7K7quKzevgL
	 UkOCyYMqhsBvvQAc8SEH5EkrURdvNWXd+M71PsHM=
Subject: FAILED: patch "[PATCH] x86/cpu/hygon: Work around XSAVES Erratum 1386" failed to apply to 6.18-stable tree
To: zhang_wei@open-hieco.net,bp@alien8.de,dengqiming@hygon.cn,yangzhen@hygon.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:57:36 +0100
Message-ID: <2026121036-flatfoot-feisty-69e2@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121036-flatfoot-feisty-69e2@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9 Mon Sep 17 00:00:00 2001
From: Tina Zhang <zhang_wei@open-hieco.net>
Date: Fri, 27 Nov 2026 08:38:17 +0800
Subject: [PATCH] x86/cpu/hygon: Work around XSAVES Erratum 1386

The XSAVES malfunction described in AMD Erratum 1386 also affects certain
Hygon Family 18h processors. Under specific conditions, XSAVES may fail to
save XMM register state, allowing stale register values to reappear after the
state is restored.

The failure mode is documented as Erratum 1386 in "Revision Guide for AMD
Family 19h Models 00h-0Fh Processors", Publication #56683.

None of the affected processors enumerate supervisor XSAVE state components.
XSAVEC is therefore equivalent for their enabled state components and is not
affected by the erratum.

Family 18h models 00h through 06h and model 10h are affected. Other Family 18h
models contain the fix in hardware.

For the following model and stepping combinations, the minimum microcode
revisions containing the fix are:

  Model  Stepping  Microcode
  04h    0         0x9040000f
  04h    1         0x9041000f
  06h    0         0x9060000f
  06h    1         0x9061000f
  10h    0         0x91000004

These are the only known steppings for those models.

Disable XSAVES on affected processors unless a matching model and stepping
entry identifies a sufficiently recent microcode revision containing the fix.
This allows the x86 FPU code to use XSAVEC instead.

Signed-off-by: Tina Zhang <zhang_wei@open-hieco.net>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Zhen Yang <yangzhen@hygon.cn>
Tested-by: Qiming Deng <dengqiming@hygon.cn>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261127003818.1208038-1-zhang_wei@open-hieco.net

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 0bccb934fbf8..ea37c48de26e 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -10,6 +10,7 @@
 
 #include <asm/apic.h>
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/cpuid/api.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
@@ -170,11 +171,39 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
 	set_cpu_cap(c, X86_FEATURE_VMMCALL);
 }
 
+#define X86_MATCH_HYGON_MODEL_STEP_UCODE(model, step, ucode) \
+	X86_MATCH_VFM_STEPS(VFM_MAKE(X86_VENDOR_HYGON, 0x18, model), \
+			    step, step, ucode)
+
+static const struct x86_cpu_id erratum_1386_microcode[] = {
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x04, 0x00, 0x9040000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x04, 0x01, 0x9041000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x06, 0x00, 0x9060000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x06, 0x01, 0x9061000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x10, 0x00, 0x91000004),
+	{}
+};
+
+static void fix_erratum_1386(struct cpuinfo_x86 *c)
+{
+	/*
+	 * Work around Erratum 1386.  The XSAVES instruction malfunctions in
+	 * certain circumstances on affected Hygon processors. Clear the feature
+	 * flag only on microcode revisions without the fix.
+	 */
+	if (x86_match_min_microcode_rev(erratum_1386_microcode))
+		return;
+
+	clear_cpu_cap(c, X86_FEATURE_XSAVES);
+}
+
 static void init_hygon(struct cpuinfo_x86 *c)
 {
 	u64 vm_cr;
 
 	early_init_hygon(c);
+	if (c->x86 == 0x18 && (c->x86_model <= 0x06 || c->x86_model == 0x10))
+		fix_erratum_1386(c);
 
 	set_cpu_cap(c, X86_FEATURE_REP_GOOD);
 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896675;
	b=OjDpP/pE7woFTTj2OzgXiWCf7yH0K4DbCzrDfuSporPV2NDglXO2m+dkI52sEQjik51e
	 InN0guNZZN5rDWnCLe/wB676XL9lpVXYwNvcsurPHCxwThzZZbHpaZgReLogpUqOzax9C
	 mCLv+egdjacpHm5ZY7ecfNBDKXmaHglhwhOywJBx4hOyFNWUlEvZz1JG52VWNkFRuX3b7
	 CtDFVuITQrFUC+69t9vfIwGKU2ilWUUKRstzZs/m7xHqh50AFT1TKtWd8QoAIAH1qZRId
	 vcyKSnsbyUHOrrXFRNHiCaC07P7kQ9jLC6thfsWgcGMlr7cVOUVusyTe8H/hIvPYlTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896675;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y+OPQxlh8vZ3KmBGaIho3BKYha6YYt6JNYzjXYBufp8=;
	b=rft/ZawUmWCOAr6XmECblWV7HXYn/zxRJyXDUhubde2DwCBw8sIlnjwXmh+/Y2o0rBNU
	 JyCy8nrBO+4tGvX1kVjPp4wnXcUoQcr9uVBg8RQi24xU4tlZ/0MLiUOjPRItMxcy1qcEE
	 muhfkjQG7Po4USQSPL4b7bYYo8HpYjnqLE4B1amAhCxjRLQH6nh/IaNiQ9KzIzMtURUdQ
	 ZOpP9MI/JHBfuH9pMlyiKtmHi+ZPn9+d3rOTssCcTHKyH2xnZDc2BNWkdFNaEg9X5TN03
	 dPEGOsZJbPHXrnc28VKxX3FLn6d8lBP6d6awR1rDMzdTfClTXAEh34gjcq6rKL8KLJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzh50Z5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA10606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzh50Z5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1511F00A07;
	Thu, 10 Dec 2026 09:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896675;
	bh=y+OPQxlh8vZ3KmBGaIho3BKYha6YYt6JNYzjXYBufp8=;
	h=Subject:To:Cc:From:Date;
	b=mzh50Z5nxG7gSRgjGsQMvVsPMFrMDbwb3ZtffUz547B+HQHCK/ujMPUyQc7coNcc0
	 DZkQ9qqJk4jMmAZZJSMGP12jYC1asZdn3V09b6u3AUzZVIu1A68hC3qaUbOOMdPF52
	 VWjEu1V+yIG9l9KGsSZ4SlpnD0PuABZc3f5dNG+U=
Subject: FAILED: patch "[PATCH] x86/cpu/hygon: Work around XSAVES Erratum 1386" failed to apply to 6.1-stable tree
To: zhang_wei@open-hieco.net,bp@alien8.de,dengqiming@hygon.cn,yangzhen@hygon.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:57:38 +0100
Message-ID: <2026121038-enclosure-unbaked-ca55@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121038-enclosure-unbaked-ca55@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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
 


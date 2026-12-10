Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918251;
	b=2UeOAKSFdVZQqzIwqjsHcvj5K3Hcg/HQ//DcaVQci+Jp4j9l6Iwngwzu2R0XNMcGYpDy
	 Ps2fX/WRZC0osReTW8soR0sI2NgH0/NBjjaSBE6cIwYZtuw3LPJ9UUwcAyrvGtRcfj1X0
	 jCnADaKGcAPwjg5KuDioYtZUME6P3GFkKIfTng+KyO8Xt6KAA8DJjQ9kegzyx9kph6hu8
	 udlFhbCEKZceyhIwQlcPSYgt1UQ0QxRggR5FMhUNb37hcsXAHsUFfdSpbDjoXPdGAPv+1
	 RSROhCYRj62zYmVZInMDkaECsUGtKcswUH/1147Xi81H1c9Q+3dmtJDuYku5p9Ezpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kD8dlX5SFL29wsvGKceSPPgG6XXS1AERMjSeS20Mu/g=;
	b=geNBjYqWspGmfAIZsxPadt9Maz4AayE/kAUIhWg7iwstECB56fltWcUPqiDRF+dTNWMi
	 uDtMnToKZFKaEW/21VMH9ztmMPfYYX1DX3bDpQr16SlAPf5g53vNZBQmnpxBBrywz8Cwq
	 MUJezuWy2sq1whu5LQz6vqc53ASbjr/DXigKAjzTm9kT4UQfTpFlqui4Usn2u36Lb4Ssu
	 yltqQWhsZz1pS+nVd8VOy/Hm+neRocFyTsBLRLktZHXsa7jS2xPYZasFxD+S0eupWCJy4
	 zsQj8QMNji9U7DDev5bN4XGVibOmbklHWBd9HOQv2YR5Wo99uWFW/RdcBapHP+wH/Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcg0nmpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E98606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcg0nmpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D701F00A06;
	Thu, 10 Dec 2026 15:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918250;
	bh=kD8dlX5SFL29wsvGKceSPPgG6XXS1AERMjSeS20Mu/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fcg0nmpgw6PSPCbFbpK7C+pLhi/3vOAVFyoOJg3lIm1JSE3IaQmwqhUmfDQhlu3gZ
	 ULgy+b77NIZq+YIpYQFbLnnP3qaIArYP78Kk0IYpt5iKIYotf2xOwQsPU4IKNzBlKQ
	 JjDJ76uF8N2MLPSK5Ofnpu1+pzoJ+WXNB3j20Im7Gy7o0BXzopm/OLZ7KpRNQGki9t
	 IRt16J8/AHxmkECrPXCOWmv+ZyDiwPD+s/6xfmL4OOtydOth5+IxbIdva5Ukn0OHYf
	 LpwFz34I72M/AygUptIdnCrZnp7eGNzdmDfEeEhmzUy0hk98dlD8NZanXAQtbSLr2B
	 80QRcYCRUKUYw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tina Zhang <zhang_wei@open-hieco.net>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Zhen Yang <yangzhen@hygon.cn>,
	Qiming Deng <dengqiming@hygon.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
Date: Thu, 10 Dec 2026 10:57:28 -0500
Message-ID: <20261210155704.3535948-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121036-flatfoot-feisty-69e2@gregkh>
References: <2026121036-flatfoot-feisty-69e2@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tina Zhang <zhang_wei@open-hieco.net>

[ Upstream commit d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9 ]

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
[ sashal: Inlined the upstream helper’s check in init_hygon() just before the existing code clears the 3DNow bit. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/hygon.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 5526209a48fa6..881801e95e2e9 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -10,6 +10,7 @@
 
 #include <asm/apic.h>
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
 #include <asm/cacheinfo.h>
@@ -168,12 +169,34 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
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
 static void init_hygon(struct cpuinfo_x86 *c)
 {
 	u64 vm_cr;
 
 	early_init_hygon(c);
 
+	/*
+	 * Work around Erratum 1386.  The XSAVES instruction malfunctions in
+	 * certain circumstances on affected Hygon processors. Clear the feature
+	 * flag only on microcode revisions without the fix.
+	 */
+	if (c->x86 == 0x18 && (c->x86_model <= 0x06 || c->x86_model == 0x10) &&
+	    !x86_match_min_microcode_rev(erratum_1386_microcode))
+		clear_cpu_cap(c, X86_FEATURE_XSAVES);
+
 	/*
 	 * Bit 31 in normal CPUID used for nonstandard 3DNow ID;
 	 * 3DNow is IDd by bit 31 in extended CPUID (1*32+31) anyway
-- 
2.53.0


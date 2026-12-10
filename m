Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919208;
	b=v3tFX24r3arYPHYhhPeZFcEBEZzQDp7kkG00coB2yQPsIaqIDo4nSjpH1eFMFLWArsL6
	 CX1Gj34RvZaxthBGky43Xg9qTIY5N5bME45wpcIxR0RVYrha7M2WLatnw0X3fvjNZPUMB
	 +2n2CiXm8DtnLLnuj1HSMHFXZlfgfdFhyDnwbbNuN6TEedcxynhZD8ulM5pLBPHViK2Rp
	 J90WqfsJE3RGK4I4ndhlvcdFo1hYxpedXIkFKlPeV/PEGIeDPp1PPLv36AM2eH9W7F7ad
	 67Gi6XVvUJ4fNRDDerUM5ToAV+oPGIioTILPuHvy+b3Bf4hLgKexn4bourqtqo360zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5nlMRd79hteLcBy0KCoPnnq+nf/gDbJP5TYLJ/qd7Rw=;
	b=OPyWH4fv88me8WPwRb8c5l+3b2d0VVfpD8G8ZKimjf35ngABYIxZAEesG5T6vIshc34b
	 nfgvrhNbSMBZgnAQods5Hn6chzlWOr+E8INv26zvhH45msfQ9LVVgyJeBngg2fAO64mUj
	 bXNcqFvuI9D1HQ73vgNr0ZqVAhh8Xc1Nw5mmxaftc8paNXViqY6doXLfMqHfR+SeMow5u
	 JO4W0RzEYGQmKJyM26mP4q8OjKqVYEaAYwAvgKhmv0s6VNtLcyPFuOQ+cIThrd1O4DN0+
	 O0h/4UHqcZi+6+BpM411IWJqYZVAH8IyEakv3Y/RoyTDaLfzjo5gdyE+zqGo6hcJ8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U25/wypB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBF5606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U25/wypB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642011F00A06;
	Thu, 10 Dec 2026 16:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919208;
	bh=5nlMRd79hteLcBy0KCoPnnq+nf/gDbJP5TYLJ/qd7Rw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U25/wypBOHnWDGOktNHf2OzeQg0H6Y9Z1AUe1Xcg4I/RZK9429ww5TkSUyVwzQfOR
	 kJ2iOQmDYevzdoZJWAgQizaRqDSu8ruuqKXjZxXzrzjjSQFmha+JwRz8mSGPO8oOL5
	 fwtnOyU80aFYo8h+MXb6aPjEr3+nXeebcm/hairadqArve3mVXwmBTYylRxJNxDujS
	 GnwU5uA/EjVax/JiHN4IVM7uhf4EngYM+PnerWTSRoCJOXWtx8HL48zCZg37kvm+jl
	 Mywfbup/10O8mHlgEftwEXse9QstutBktEHeniIzCS0ZOXoL13GKbpqS8ivE8ET1Ox
	 q7HJlu1BcJM0w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tina Zhang <zhang_wei@open-hieco.net>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Zhen Yang <yangzhen@hygon.cn>,
	Qiming Deng <dengqiming@hygon.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
Date: Thu, 10 Dec 2026 11:13:26 -0500
Message-ID: <20261210161256.3618205-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121037-kelp-tropical-14df@gregkh>
References: <2026121037-kelp-tropical-14df@gregkh>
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
[ sashal: Inlined the microcode check in init_hygon() using x86_cpu_has_min_microcode_rev() with explicit x86_cpu_desc initializers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/hygon.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 6d3a276cbcba4..aa67686c516bc 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -10,6 +10,7 @@
 
 #include <asm/apic.h>
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
 #include <asm/cacheinfo.h>
@@ -295,10 +296,36 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
 	hygon_get_topology_early(c);
 }
 
+#define X86_MATCH_HYGON_MODEL_STEP_UCODE(model, step, ucode) {	\
+	.x86_family		= 0x18,				\
+	.x86_vendor		= X86_VENDOR_HYGON,		\
+	.x86_model		= (model),			\
+	.x86_stepping		= (step),			\
+	.x86_microcode_rev	= (ucode),			\
+}
+
+static const struct x86_cpu_desc erratum_1386_microcode[] = {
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
 	early_init_hygon(c);
 
+	/*
+	 * Work around Erratum 1386.  The XSAVES instruction malfunctions in
+	 * certain circumstances on affected Hygon processors. Clear the feature
+	 * flag only on microcode revisions without the fix.
+	 */
+	if (c->x86 == 0x18 && (c->x86_model <= 0x06 || c->x86_model == 0x10) &&
+	    !x86_cpu_has_min_microcode_rev(erratum_1386_microcode))
+		clear_cpu_cap(c, X86_FEATURE_XSAVES);
+
 	/*
 	 * Bit 31 in normal CPUID used for nonstandard 3DNow ID;
 	 * 3DNow is IDd by bit 31 in extended CPUID (1*32+31) anyway
-- 
2.53.0


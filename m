Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919463;
	b=sz4MIp1WxxG1qvfOVPKetClHaxHYOk0J7Ievgt78EDW9cdyNfuMCTi8x1spXsYcNbtRW
	 wyya71KBmyt7Ki5AqaIxjg9QK/3BmBkvOEua1v7VgWVPgy6pzfGyqzodrGu2fmq3Uz3Kd
	 3h7VLxhBoVqK8nHGMusZBW0O+XmJCsBUFe6mU9eW7aIAMTby2//wFu4xa5gzxopJM6+J+
	 1qnnKL46tb40fy64YcWqz8oQUJAA0VwViKFKMYt/H3eTbgD5/5j1qIC3dr/ejvqQZDvWN
	 SBfx9DKqmc5VsX7yKGhvxnp2eBJdCQvaxoYy/yp/KGBuyuRTqRBpR0mJy3PHd8u3NhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9VsPNu1N3CKpLKaDquwYO7bJmyVp04dIcMwWKKxvhXk=;
	b=PDqsj2Q0W0mtRn5SUKr52xjdgA+YMqAt5ynt93zNrnKa/LV+KnEEucr6DRnzrfJpYu8t
	 iffwhVMYYQip2I80zqTkazwMRmos2TiXdxBBXjjfFdI8vPbZ14yuMrv8MeMwA95mV8f/D
	 LbIk19X1HRMhN/RrPKU7DnWeIp7moFNmzdB0ZlvJIL3Mm7imk0sPVJY5I8gF+06CqQwLQ
	 AY12RF8FbDoUUNbnU0v5JcPZn2tK88MVHAL4Q+AY9ImOd231F2mvFe8Ier5cskHLQHe9x
	 a5dhuQQqNkK2rEniGLWypynAhag8GqD0Ky7jRz1Fkpv2ltOt0SBOBoAyMt8uJJ25FYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqPLJoiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1F3606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqPLJoiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71131F00A13;
	Thu, 10 Dec 2026 16:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919463;
	bh=9VsPNu1N3CKpLKaDquwYO7bJmyVp04dIcMwWKKxvhXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KqPLJoiE86pLu4QVZ+4cmCwUyad2lueTNZL0jT29y3LMGTMpeCo1/KKwbuwMkPSrZ
	 YA4XsKo1VDBLCspFClLBZHwCVtRm4QBdW/yCPr2cSi80cTAeON2KV2r3FAcMAlBtwS
	 Hy0P+DdKTMvDxQHfTc0Eat7rTwf6by28cPl+ozk8hM8MoyeEHcMBz/Y3T4hB3ModOR
	 XQ0PYwuQrZcYSMVzkY5PgZRurmAW5fz9HdSyjuZXlmrCkBMNpotPSPTYwncLbAema2
	 Qbz56/MXmkTlQGp82y8rz9NJ/YfqwWjTm1XNuKqTLU30moRopUZxAuSnmpfcqBXMKh
	 S59Sp1WdVYSNA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tina Zhang <zhang_wei@open-hieco.net>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Zhen Yang <yangzhen@hygon.cn>,
	Qiming Deng <dengqiming@hygon.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
Date: Thu, 10 Dec 2026 11:17:41 -0500
Message-ID: <20261210161710.3625693-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121038-enclosure-unbaked-ca55@gregkh>
References: <2026121038-enclosure-unbaked-ca55@gregkh>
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
[ sashal: Inlined the microcode check in init_hygon() using x86_cpu_has_min_microcode_rev() with explicitly initialized x86_cpu_desc entries. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/hygon.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 3b8aeccdbc9d5..05cc006b9cab3 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -9,6 +9,7 @@
 #include <linux/io.h>
 
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
 #include <asm/cacheinfo.h>
@@ -294,10 +295,36 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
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


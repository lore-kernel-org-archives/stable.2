Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919028;
	b=e78FAGTeI6bgFFPb7yU7LGoWgr+/fK6EE6O1hiir+Gu3jqDtJtK4B9NB2PenUkvwgUyH
	 QCcP6oDlMqlDu+OIlk+yqRAZLuvYCfd2pGQP4VKUwIWdUzfXsWVlpuDH1H3VknMHZOuEO
	 PmP4P3EBxr+95Jznrj8426u466swfNp4ULOBis9WKHTGMzBx+gf9k5JOLXkhNXh/B7UsS
	 hBR5EYaYLpMWxyJny8h1ywNDbVMQfWcv6jYPswj++X7MWFacIuc62eK3uD1SG4wdwhTo0
	 9TOh8vxHgyVvBc/L3ies1zsZE3YYBHYeL43T0/07R7DDYiybfkScNXksnzt2Bup8IlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i4rL8DriMvsCYooPoCaVBRA50+uxkzbBzGZEKlv58/Y=;
	b=3szu0E3pxhLs8iuxHcj0688XuqLDtgFc9mDDt8Qp/QWc/YR+e+nCDluzC4j2Cix5Dgbu
	 +DwZpFf1IGr93jGy4VteYNRkQfgfeNM9u3MXv9VSVVMPLYgZWwCG8AA3FsJlCfYezw7zn
	 VzR6iTp2/74JZUIfvTKPGJ3l4/ryWp0q82+wiZeok23VSpJpMU5iIDxLRSWnA7V1tNz/5
	 MHeq0wjZBtm5N9JQbO4nQbxWGtPhFedc0TYjnnYAAz0+dhistMSaviHIY0fc0tfZwS3D1
	 wwUaFXcs2TgVtSpII9kyBOrZGjKZCzC2r0SS0rar1t7vHbOpv+m3gvdfDy8Im3nhJKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQwqNsK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB64606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQwqNsK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1041F0092B;
	Thu, 10 Dec 2026 16:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919027;
	bh=i4rL8DriMvsCYooPoCaVBRA50+uxkzbBzGZEKlv58/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PQwqNsK7hlI0PJdQjX2ftOvFBrl/cIc8zsJG2RjmxA4yh/rlc8fNby4RwswcXZtdB
	 0stAZTSir8uSFj/9NTK95PWOroVxT7/MAJ+pLeDmLac3AWbhv9EV1WTkbn3QI/e/pt
	 tLpe5cKSBHBrN6hzsLvZE0RS0/M7DIpYE5bkju+KuVX8lrn24stOb6+AaFeMqYqU2r
	 CzFrDhZgkEGUxHBtGOneAUNj45FJMHvzPHsRarijgjKGSbPtFMqHgUZ5CPNaM+ByQI
	 ehnM5bX1z+CimuAUdhcodomBM4HLxGJvRWQmzDVA4SpAEX2X4axiD5F2YN5v6m7Qpd
	 GkoIYS3w2uFxQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tina Zhang <zhang_wei@open-hieco.net>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Zhen Yang <yangzhen@hygon.cn>,
	Qiming Deng <dengqiming@hygon.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
Date: Thu, 10 Dec 2026 11:10:25 -0500
Message-ID: <20261210161001.3575180-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121037-lucid-thrill-1df4@gregkh>
References: <2026121037-lucid-thrill-1df4@gregkh>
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
[ sashal: Adapted the microcode table to use struct x86_cpu_desc with the existing x86_cpu_has_min_microcode_rev() matcher. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/hygon.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index b6485817fb680..97817177bd6e7 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -10,6 +10,7 @@
 
 #include <asm/apic.h>
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
 #include <asm/cacheinfo.h>
@@ -167,12 +168,38 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
 	set_cpu_cap(c, X86_FEATURE_VMMCALL);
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
 	u64 vm_cr;
 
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


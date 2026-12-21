Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814501;
	b=cDRbx0nSJH26K8ZsE77u4kK0Sqjgv9R86/jbxjxH5svwMGfLke6kwkjYTXiN/5A4ARGe
	 V+qkhla9FnnLy4DOnWvbxt5m15DbwofurHErLq/7vrLN7H/cB7akT8zQe1Rny7A5m8Y43
	 BUIK73afM/JZop9Oz8+qwN4+o4ZVKU3pcgy2Q3Yq49qmwvWRgJHe7vr/TFusg3rNMoJqf
	 nck7+tTEbgX/y+5vyzo2sLIk1rtCTdkVwVLV/ME5qcFKk6sRRyacIlaWuQp+wcSWj7MlQ
	 EBS3D9LsRF8xCYHWNyCtMubYHs4wzhuHgzYVfUyUeeA2QFn7K69iexlz58YhWqP5xqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=z76EIiHUDbU96inFT6d/43qr9sX2KgRbtn0zbdEmGi4=;
	b=LV11LCcQNccj5yOW5+ElnWpsOXi9AKQ8BTLxHm1VhLc/VNUxjfMUuwYP2sFYGGSRiAXW
	 8Ohl1do3So+muXSdgzfbjfB/HmzI5SypGeVjOQVsknAShchbdeg2vzVSmdy0Uaf4BWpKX
	 JiPJ2sueaYUjCkSvqTUppUFTViFIcZ83RZ0m1nW2KdiTowp/aVqiQZguVxnKO2u4yL0Xa
	 jyt5jxfwh2xkFWRr1m6wJg6SMqIobIoA/XgWH4AJ85hVPUTRON7CYtJam+p+E9t9inpkH
	 d/HTuBU8rC5+M7JfZ1EZj+2gQ2ilhIq9P53eZkm5slr8oJAzXpblvzNXLfVcq7PO6+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9umky6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAE7606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9umky6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F08141F000D9;
	Mon, 21 Dec 2026 00:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814501;
	bh=z76EIiHUDbU96inFT6d/43qr9sX2KgRbtn0zbdEmGi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n9umky6BenJa4EKVFpqX/uxtzJ9paiROVvVndmTHWHizUqhDUh1W72JMAt6h/+sic
	 4ia13Rx3w2k3afk81M3SAMtBh9Ix6KXwPFzcoQn9gPpdnHPnbEcKKU6XJQTU8tBXmg
	 I8uRPHpd0NG25Fih4JwfZolN6k4TOetFJYPLkrSkoML98xcVrQFx4FHNjTOcG5jv4S
	 Y8Z15lHicHOkMNbwT3qdWeO4u/azeNnLcdYBb9PxNcDcwJentBJhKprXnhf5B2p5NI
	 arP8CvmaPyQx39Qs5v60LKT+WLvC2TKuYHMDhYIHW9iAQ1WpIVwiW3YzP9HVX1XlCa
	 6p3yU1jY0LPhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: George Guo <guodongtai@kylinos.cn>,
	Jinyang He <hejinyang@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] LoongArch: Fix PCALA64 relocations across a page in modules
Date: Sun, 20 Dec 2026 19:54:59 -0500
Message-ID: <20261221004445.256314-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122051-envelope-tuesday-cae6@gregkh>
References: <2026122051-envelope-tuesday-cae6@gregkh>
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

From: George Guo <guodongtai@kylinos.cn>

[ Upstream commit c04d2157ec0a5a9034af5eb2bc4114821e08ac51 ]

The extreme code model builds an address with

  pcalau12i  rd, %pc_hi20(sym)
  addi.d     rt, $zero, %pc_lo12(sym)
  lu32i.d    rt, %pc64_lo20(sym)
  lu52i.d    rt, rt, %pc64_hi12(sym)

Modules use it for per-CPU variables.

LoongArch psABI computes R_LARCH_PCALA64_LO20 and R_LARCH_PCALA64_HI12
relative to the page of the pcalau12i as lld and BFD do, but currently
apply_r_larch_pcala() uses the page of the lu32i.d or lu52i.d itself.
When the sequence crosses a page boundary and the 32-bit offset to the
symbol wraps between the two pages, lu32i.d or lu52i.d gets upper bits
that are off by one, and then the sequence silently addresses the wrong
memory.

LoongArch psABI requires the four instructions to be adjacent, so the
pcalau12i is at PC - 8 for PCALA64_LO20 and PC - 12 for PCALA64_HI12.
Use its address for these two relocations.

Cc: stable@vger.kernel.org
Fixes: 9bd1e38032fb ("LoongArch: Support PC-relative relocations in modules")
Reviewed-by: Jinyang He <hejinyang@loongson.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
[ sashal: Kept the existing 64-bit-only form of apply_r_larch_pcala() with an s64 stack and no CONFIG_64BIT guards. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/loongarch/kernel/module.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/arch/loongarch/kernel/module.c b/arch/loongarch/kernel/module.c
index 36d6d9eeb7c72..e2b5b7e8e032e 100644
--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -313,12 +313,33 @@ static int apply_r_larch_b26(struct module *mod,
 static int apply_r_larch_pcala(struct module *mod, u32 *location, Elf_Addr v,
 			s64 *rela_stack, size_t *rela_stack_top, unsigned int type)
 {
+	s32 offset_hi20;
+	Elf_Addr pc = (Elf_Addr)location;
 	union loongarch_instruction *insn = (union loongarch_instruction *)location;
+	Elf_Addr anchor;
+	ptrdiff_t offset_rem;
+
+	/*
+	 * In the 64-bit sequence
+	 *
+	 *	pcalau12i  rd, %pc_hi20(sym)
+	 *	addi.d     rt, $zero, %pc_lo12(sym)
+	 *	lu32i.d    rt, %pc64_lo20(sym)
+	 *	lu52i.d    rt, rt, %pc64_hi12(sym)
+	 *
+	 * the upper bits are relative to the page of the pcalau12i, not of
+	 * lu32i.d or lu52i.d (psABI v2.30).  The sequence may cross a page
+	 * boundary, so compute them from the pcalau12i.
+	 */
+	if (type == R_LARCH_PCALA64_LO20)
+		pc -= 8;
+	else if (type == R_LARCH_PCALA64_HI12)
+		pc -= 12;
+
 	/* Use s32 for a sign-extension deliberately. */
-	s32 offset_hi20 = (void *)((v + 0x800) & ~0xfff) -
-			  (void *)((Elf_Addr)location & ~0xfff);
-	Elf_Addr anchor = (((Elf_Addr)location) & ~0xfff) + offset_hi20;
-	ptrdiff_t offset_rem = (void *)v - (void *)anchor;
+	offset_hi20 = (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0xfff);
+	anchor = (pc & ~0xfff) + offset_hi20;
+	offset_rem = (void *)v - (void *)anchor;
 
 	switch (type) {
 	case R_LARCH_PCALA_LO12:
-- 
2.53.0


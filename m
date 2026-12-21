Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818565;
	b=VL1YGYX7lslO428Eft6gkE/UJPfKxR6c62Iiaj+PeeWmHVqkueD1DtnOquMzLMNL4F8Y
	 S8mzih7heutgY/Y0G43u4PO2CkqgQfvvM8iEfrVfwBhNcsILVUMo9HTjBvfa3RxxnUkA5
	 CoEon97dEXEDi85lHWZ7LlQSjTayloiBGC5Tf2xCqTZtzWlUvLziyfAXzU5bPeTcP0YSv
	 NQbGtmlGUfZ3x+PSVHr8qlrR7VEypjlTwetForRgyKnRIvLUl1AvGxFnR72YjqUyWkrvH
	 tV8XBvUz/VFoLT7yPzV1f2JeC38NImMMLCd6ijD9aTShcZhdNNf5CMVw86n6wups/DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3vIymaYq2PEp//Xz+7/BVMIRxpv8uXy4xDOK6uCNfx4=;
	b=iXj6ilnN0oJJyei7oQqTPpLrBIV+1DAv+aS+lFc2LmkzZKwFKuysq92ID+3DM2tS2HZA
	 6yteyORM1dtMTaE9JwHb+PgZQrPj830oyFiP/1Omv/gxJaIR1PPvfmuiMUHFzmaOi92WG
	 OVcMmCwKHrlUlYVWnJ36UtoirgqbNW2uhD58EJObwQMlhL21nkpD2M/sRB5aBY6ZDyfis
	 f2K6o2Q/Cf3318NEoHkcEUcFw8yOTp848zS7Pi44/z8m7m0/niAdu8ix2OaUBQyujpC2a
	 Cw7zoxM6cFZMpdR0fnPMxf/XsRdMw4m8AN5o2TUhgl8fywcVvcwu94Uu6qEkYFypXuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxqGhqho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD90606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxqGhqho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490B11F000D9;
	Mon, 21 Dec 2026 02:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818564;
	bh=3vIymaYq2PEp//Xz+7/BVMIRxpv8uXy4xDOK6uCNfx4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gxqGhqhoB0jdCCC8ai5I6XzY1H93Y0MI/OCV6HTnIurHjwM8CYs7su8u45YBeWXkw
	 Bey0gCVpbaPZQWhBAEGWP6Q7zgcpt/Rxg1HQSj4004sbziH5m8Vz3GMJvCtTb/rBHr
	 bk2fJZRrfb26Ig7MDbLbvh/VIv7W1FxWSNAVYaN3kcHuzpcAK389r7QaTGgkMlPK6p
	 I92z8DcAiMv5t1iEiS0085r0LF1TyJZFRWfeA52zlOYLIwnh7+8Wyxt4vhsVLebhKh
	 XpZ97xaZwTEJfTDdpKCpTy5NDCpQBILY8flUbC+vTlYjHHIbv+MT/aJfWK2O5QS9Tz
	 HIThY1c69SUxw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: George Guo <guodongtai@kylinos.cn>,
	Jinyang He <hejinyang@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] LoongArch: Fix PCALA64 relocations across a page in modules
Date: Sun, 20 Dec 2026 21:02:43 -0500
Message-ID: <20261221015224.725179-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122053-ethics-itinerary-cfb9@gregkh>
References: <2026122053-ethics-itinerary-cfb9@gregkh>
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
[ sashal: Omitted the CONFIG_64BIT guards to match the existing unguarded code in apply_r_larch_pcala(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/loongarch/kernel/module.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/arch/loongarch/kernel/module.c b/arch/loongarch/kernel/module.c
index 4f1e6e55dc026..688518a65ec0a 100644
--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -307,12 +307,33 @@ static int apply_r_larch_b26(struct module *mod, u32 *location, Elf_Addr v,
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


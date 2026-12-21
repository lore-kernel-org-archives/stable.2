Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817193;
	b=lTWG0JmsaxbljER4FUVqxDt4zNo/4N7MaOzHpgqUE3trbcyrohkMqhSGls+rAr/AeBye
	 7IrmOUWc+iHbAilQ0CxVVzvvDVMNJc1daq1RhSJjbSdFrcUTo3fLrIkXIy6Y+01i3kQTT
	 9DRRSJsx3KPICubt39LjXhoCByOC+ABf7UBOjAZFBNsfYJiY2qeZ2j5vuNXMXUJ4iGQWg
	 eiamluY1JC5YOQdZUqIXkmlUElxEElmekqmuwc+o8mBc8cJPgm8S2hrLoThQD2PGj41O2
	 gr04TdsdycqdwDuzr45FMvK6M+hw60sBcuKP0sC1UmJUKyoaOBBcg10X/OYpI8+uUJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DoJm3O1uePK0ADWzLdpe7u9YPEUQ/lRTdDpPj3VT0O0=;
	b=48EF3TOY5E9w3bzqe8mZFJkp3nt7roHmO/Kqeh+OtlIdyTHCWlRub+nkNN16rsP/2813
	 5dP1qYKtC8hTEy3NxFdvh/F7U6TKqPOEV834HtIUbYzelwnlws4oVAXb8CUGi66zmzzjU
	 ReCnJVqkJtMj0kavjj14FeLqLecXcMBuyY7tnB6QXEseLXhBVrsuNhOnaV8Y5fcHhxXNt
	 hpy5UUNIdcMQSUBojmkNdZdKNajMSskvOUpPeyxsIMxGcx90uPzr7XwxYQTjjS6YZJTg2
	 o4xhk3B1bU8wvhSU6YBW9gM4B8NQuQLQeaoCF+yLNBVKIrCcEZB9+bWcIfvnn1kcmjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJeoNoX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FA0606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJeoNoX+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F236F1F000D9;
	Mon, 21 Dec 2026 01:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817192;
	bh=DoJm3O1uePK0ADWzLdpe7u9YPEUQ/lRTdDpPj3VT0O0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CJeoNoX+0x36ltoMBfwNtUxMLH6BVMa4re78KT00vhg5ITInRzwZhVjL/gu9fLmuL
	 QddLuqDMhj4fzGKSvxmUlGPL98c/d0nDFYUwr4CJboucZZYk+Jerhs2b+aN3b4v6/x
	 HK+Ux0Xx4IstYS73pywAHnLqvMVZpNrRlZKmdOWZTWxzrRt+1TKrSZZGGq/e51IOX8
	 3sKxEZodnIu9ajpk6WAM/OjGMzUTUWRl+v+2BTZJUXebAICSRR8yPxBUA4Gn0cwo/g
	 dlUkUysRRX5KjFVmjKZEv/Ae8O4O07m9MHYXGGFk3+SPeo2cuidy2vEATQiOrryXCG
	 7+m832c5pbTxA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: George Guo <guodongtai@kylinos.cn>,
	Jinyang He <hejinyang@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] LoongArch: Fix PCALA64 relocations across a page in modules
Date: Sun, 20 Dec 2026 20:39:50 -0500
Message-ID: <20261221012936.617021-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122052-tabasco-scope-d464@gregkh>
References: <2026122052-tabasco-scope-d464@gregkh>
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
index b13b2858fe392..104384cb3ac38 100644
--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -312,12 +312,33 @@ static int apply_r_larch_b26(struct module *mod,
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


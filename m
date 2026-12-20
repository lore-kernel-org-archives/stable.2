Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786600;
	b=CGqK3WiAWbF8Vq82BOlgdDwlWCiwuzMh8XsoTzbJ3DvGzCKE2zp1xaUt0umQ+6HKed7H
	 FJukAoOA7ceKUR4GrPkSBCSOP6FipajItKz17AmbFx5qRPhXFchrlWVm6ZtK91/HenQeq
	 p+BYaJEX3OBkm1ljo3OH/9xpggI98uBbOoaF7xubh68TLadfxmSOAFL9+bFyn87rMBOZI
	 HUCwV4EYknKKKNkodtS5GWrhkXVMAkeb9eR32dmSBbQIodvWxWf4qT/GDoMGti8RALOFP
	 JWjpuX8xbzo7VG9qoPVeBcaEILmZQFwGXOjihL161thMCnm44rQAk+qbMv9A5m7yy5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786600;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XhKuzfg+MI+6nEDogA3bBFGHXuUX4He6NS93LlG2oYA=;
	b=Z+0Vr6U19Fss6f6Rqws+JNcOUJpgMjFsPwU7LLSNKHN0dquGYjhbIzCLncA5UbCEBTi/
	 KqM+IlE5pr5i3uW2WR08puAjhnzObKgfhY4+wTEtAOEl6M7cw994V6pbA3rZ/HKL1gQAE
	 olxgidoccJ6m/M8KDtc6kPvTiic950/dPtyazebTN7nKumo0cXiT15lMAJZiIOumTapwp
	 iwxbqrRy/LPprwFvHfy1EOe/8PAU563vYcjv/aBPq6HmxptN7bx4nBGcYxAjE2zn0RHYd
	 VmjrNVazhklWtyFOL/0dlx58xq2axiCL+sOCRrWETnzNVEbcAqA7AeOeLAE8vqo+9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LoMKYZx8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CCF606A681
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LoMKYZx8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B385F1F000D9;
	Sun, 20 Dec 2026 17:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786600;
	bh=XhKuzfg+MI+6nEDogA3bBFGHXuUX4He6NS93LlG2oYA=;
	h=Subject:To:Cc:From:Date;
	b=LoMKYZx8vfSbzkBKMuw+jd9RWg9ubmSC4xQoOuAhQLdS/5llq1g6WzFpD9sBw0doL
	 WAfrxfrnz2eB1nDyprCyIRjTAGHj18LdpOKCxI9OjyYxRGBRmp34uJQv0tvAY1zXwp
	 Fz9YHEB5acnsvDNjhjXyGMimEePDe/rbv/9T1AZo=
Subject: FAILED: patch "[PATCH] LoongArch: Fix PCALA64 relocations across a page in modules" failed to apply to 6.18-stable tree
To: guodongtai@kylinos.cn,chenhuacai@loongson.cn,hejinyang@loongson.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:04:51 +0100
Message-ID: <2026122051-envelope-tuesday-cae6@gregkh>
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
git cherry-pick -x c04d2157ec0a5a9034af5eb2bc4114821e08ac51
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122051-envelope-tuesday-cae6@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c04d2157ec0a5a9034af5eb2bc4114821e08ac51 Mon Sep 17 00:00:00 2001
From: George Guo <guodongtai@kylinos.cn>
Date: Wed, 16 Dec 2026 22:35:38 +0800
Subject: [PATCH] LoongArch: Fix PCALA64 relocations across a page in modules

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

diff --git a/arch/loongarch/kernel/module.c b/arch/loongarch/kernel/module.c
index 7d4d571ee55e..2981de0f2839 100644
--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -355,13 +355,36 @@ static int apply_r_larch_pcadd(struct module *mod, u32 *location, Elf_Addr v,
 static int apply_r_larch_pcala(struct module *mod, u32 *location, Elf_Addr v,
 			long *rela_stack, size_t *rela_stack_top, unsigned int type)
 {
+	s32 offset_hi20;
+	Elf_Addr pc = (Elf_Addr)location;
 	union loongarch_instruction *insn = (union loongarch_instruction *)location;
-	/* Use s32 for a sign-extension deliberately. */
-	s32 offset_hi20 = (void *)((v + 0x800) & ~0xfff) -
-			  (void *)((Elf_Addr)location & ~0xfff);
 #ifdef CONFIG_64BIT
-	Elf_Addr anchor = (((Elf_Addr)location) & ~0xfff) + offset_hi20;
-	ptrdiff_t offset_rem = (void *)v - (void *)anchor;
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
+#endif
+
+	/* Use s32 for a sign-extension deliberately. */
+	offset_hi20 = (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0xfff);
+#ifdef CONFIG_64BIT
+	anchor = (pc & ~0xfff) + offset_hi20;
+	offset_rem = (void *)v - (void *)anchor;
 #endif
 
 	switch (type) {


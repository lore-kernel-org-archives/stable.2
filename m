Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786603;
	b=nTUWSanrYlyf8h16Xv6aQo8T8JflSjh+flrWpY53YsCX6mw8Pkw4m61qkRwpP+Mb0+XS
	 fGtB9lvuiYSh0iFwkwgabBB3pJMYhiL2GZa0o7h3Iu6THW14H0+S3NbEizvMhkSl7Bhi2
	 4NbcinaiUSHbVhaxM8LXVjRX2sEtzlX8H9t4+XkfU21t80eQNLgy+K1P2P1eA8GgRcCH6
	 gtYgVqrUN4OPG66sNMH338lv8OIAZTNMGize3suyDUZXU0qp2dsnbGKxOJHbNgOTh0OP4
	 d87ycXaGii/1MEBSAlHav2If/bjfQPaysPblu1ZoZHgIoTKYZw+I3bkbPTnfJ0yIqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786603;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eyva5mlSdLUXomepM3ETgUgns+DC5U6sfGLXTdlJjzU=;
	b=k6M8yl9gQdEyZYwBF/vKDlWM8wFHVhqZN7YOMhLai2SH6hygXB44iHA9NvkfqrBSUwDX
	 fe3C+mzPjC0ZtArK1ROv601RZrV5KOTNarwRPtw9MOrmSRs0RwqrastWAZPigbBg9PaGm
	 kQ1+zWiv2fyQb1T2EUSJMjbzFDVPT4ExX2c+7dCtIuTyQQddiH+xF74YIrp8Jx7kUBbeI
	 RLs1VRK4NWIRT8pkd+6fcer31EyKUbp7TZrWPYNDQNkTd06e3yNVg+S4Hz6TatW+4tdk1
	 Q0lnFo3bbpDMn9/s/6ZaLh5iCdi+7Dq3g7yIj15Flj3iZ27CEQnaIlItJ621L+/jbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgx4nQ8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F5B606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgx4nQ8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784531F000DC;
	Sun, 20 Dec 2026 17:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786602;
	bh=eyva5mlSdLUXomepM3ETgUgns+DC5U6sfGLXTdlJjzU=;
	h=Subject:To:Cc:From:Date;
	b=vgx4nQ8hOEj2GPns8pC/vKLZ0xTVnUDI4bSjOdHjo6v6EBNk+KPprMvvSMP2KXJW4
	 fPcHl+0etUw8te2jPmy2znZYgJsENbg10o28x8pAU8MWSftD7ka4a+XYn1ELaewjFA
	 5i7RaJbqJSeKAHvQYIwpB2M521zeLpbhvNgGDeII=
Subject: FAILED: patch "[PATCH] LoongArch: Fix PCALA64 relocations across a page in modules" failed to apply to 6.6-stable tree
To: guodongtai@kylinos.cn,chenhuacai@loongson.cn,hejinyang@loongson.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:04:52 +0100
Message-ID: <2026122052-tabasco-scope-d464@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x c04d2157ec0a5a9034af5eb2bc4114821e08ac51
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122052-tabasco-scope-d464@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786608;
	b=KhyVv08d2PnLLDpfWWu30TEJMlQk313aSKQ7mO1h9jfjqDKjkT1zbddY2ptZcoZ+w9K8
	 Cc+uQ4woR9OXCcxdQQJRR13bY3aRyv4mnU7ypbL6qwLRDJ9dXRR5+18p38/58NybL5wCK
	 IHFxYeNKN7n9rXgSz+qt6ivB1pfI0UtvK8+QGS452B667HrKKxYP9KgjHDNk1eP9ypKHa
	 NaHKMoPfgPYQTNd5MA7sVoJPSz0RlTNA9IigIZDU0yTBZp85q13G0OcHRh4ZOu9pIofTu
	 0jgHRTzCSHLPDI06GHInTz+h5RlrhHDMIwL50a4wiKGjog23H9xj/zSw+KeC91eEpBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786608;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VXtXlABXC1daEfj4TdrJH2VOy00eoMbus6no/zFtZfE=;
	b=t+Mg+IyLqnBzZcMinYKi+ElMFhcYVW9bDatqquPbJUmNHFE7sUVNSxP28zV2JtpgIh4R
	 iY0XiwySR0IcWJzGoTZj3f3bZb9JMujvg9m+9vJFkdDC/2UokEQzc7TvFLp60SXq3PgPX
	 SvUz24YLV90o7YjzKEDw1sbrgMISFTSytw3PaSnE6luskrcGGY5PZoQ5k8fK+IZ5s0ET+
	 VJe7/FDmjW+lYVl96kMwFL438zc1r4YNBcI7r3dtIWTagMTAN/icgytNTobpf2Y3euTJC
	 QmoQ+hie5wbHg5FtAaXIDUa+7XtZnmPjCbC1oVErh+PVj3y+m/9i7Wl4Q6/KR3D1o9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="z/C+YZU1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA41606A334
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z/C+YZU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90A51F000D9;
	Sun, 20 Dec 2026 17:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786608;
	bh=VXtXlABXC1daEfj4TdrJH2VOy00eoMbus6no/zFtZfE=;
	h=Subject:To:Cc:From:Date;
	b=z/C+YZU1+UGbV4ixim4T84tMD01WAudDNiIvCfB3V7pkQSJBU7GVG5pxn8BQnozrr
	 i1ervC78eTQBAA8V/OGVn8YBE8eIvljssZJh7gU41y90G8BYQLM9LeFmWy09AuRrkl
	 LbunVD7DFKQTOrmRHYPhML8xDOB1L1ZolOGbWYeI=
Subject: FAILED: patch "[PATCH] LoongArch: Fix PCALA64 relocations across a page in modules" failed to apply to 6.1-stable tree
To: guodongtai@kylinos.cn,chenhuacai@loongson.cn,hejinyang@loongson.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:04:53 +0100
Message-ID: <2026122053-ethics-itinerary-cfb9@gregkh>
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
git cherry-pick -x c04d2157ec0a5a9034af5eb2bc4114821e08ac51
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122053-ethics-itinerary-cfb9@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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


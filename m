Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355617;
	b=R9MFxLYg9K7siYHtUyT1+RXBHcGLZ55Y4lHzxe5yBK2yCf3L9LrOpRERqM5+FaIU9Q+m
	 SFdsFyoTIgpozaKgtzojclTsHdT1GhcyLipuLSMLrV/cnm+1kMTKCbEQvJHiodkLtHug/
	 GL2eScytAQYM+FbQodRE6ly6AdP3mD725W60y8C7ku88pwSaqnga/lgVHapG6ry+C7u7t
	 cvWFJywQvzh/3PaxR6+k9YOAPnFn21ZNoV3Rl+5in8kXGcd7UO04B7d/RJc5NN6I6TwkQ
	 ZNcQZxTm52mPCpWkjH/NDUbkwZThRQk/UDLR5It24XLdtxdt6A7YPdQlUdqS9ZlCceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355617;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Npi3QXp0d2dJWMLj2MR05I8eeFYSl6mgBeRyVpdOTDA=;
	b=YtTIEw/fLIXmcrgEusJ1e/T5JQd1TJxEZX3UdNHkgbmz6uBq2SnKZzSgfpAa9mZEix36
	 TYMshmYd38WirKN+usAcICOqPVOemOTDViy8YTvXoTi/MOmFDjiaFZnAQdOsVb9qCrsyH
	 ND8+BOiYXZ8ds6WxVktpNnK7VBNdGs0rOBIXmnHidwfUt8yvLfw8uvpIb/Z0N6/r/3ax0
	 Y6LY9ezgJwzCtYcLPI+4kLh5lFVbDsrzgib/0Fkxo7ZTmovPXipCpzb7rp6TQtzXl+V0c
	 dLayIi8zmpTJ2XiFtcSgIPnPGYqKY3tUep1e72lOxeUwuHdiYcKxZByZeIg5D/13j3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="rQO/2fGC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98521606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQO/2fGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6BA1F00936;
	Tue, 15 Dec 2026 17:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355617;
	bh=Npi3QXp0d2dJWMLj2MR05I8eeFYSl6mgBeRyVpdOTDA=;
	h=Subject:To:Cc:From:Date;
	b=rQO/2fGC/D+Qe4+nRct8qEnd7owPE3XxbeyPXqjsAeWQmF3aMuXlUQQrsv4VCMJix
	 mk+m+mgRVV1CDMLCzz5lJzUlDJH2pi2bTd6zdj4VC0ng/zcCuDcFrjaxsG9xRe+t6O
	 rxxWEZvXybraV2npKBJ7Sa0R8srZ9JRrldtyxS0k=
Subject: FAILED: patch "[PATCH] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not" failed to apply to 6.12-stable tree
To: mhiramat@kernel.org,oleg@redhat.com,peterz@infradead.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:16:44 +0100
Message-ID: <2026121544-autograph-coat-a6d3@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 26ad5e531d98f084752eca22494ebcd320b9ba04
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121544-autograph-coat-a6d3@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 26ad5e531d98f084752eca22494ebcd320b9ba04 Mon Sep 17 00:00:00 2001
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Date: Fri, 4 Dec 2026 15:02:02 +0900
Subject: [PATCH] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not
 set

install_breakpoint() only inserts a breakpoint via set_swbp() after
prepare_uprobe() populates uprobe->arch and sets UPROBE_COPY_INSN in
uprobe->flags.

If prepare_uprobe() fails (for example in copy_insn() or
arch_uprobe_analyze_insn()) or was never called (for example when no
matching VMA was present at registration time or consumers were filtered
out), UPROBE_COPY_INSN stays unset and uprobe->arch.insn remains
zero-initialized or unvalidated. During uprobe_register() error cleanup,
unregistration, or uprobe_apply(..., false), register_for_each_vma()
still calls remove_breakpoint() for any mm with MMF_HAS_UPROBES set
(such as when other uprobes are active in the same process).

Because remove_breakpoint() calls set_orig_insn() without checking
UPROBE_COPY_INSN, if a third-party software breakpoint (such as GDB) is
present in an anonymous COW page at that address, verify_opcode() allows
the write and overwrites the process text with zeroes from
uprobe->arch.insn (and decrements ref_ctr if configured).

Check UPROBE_COPY_INSN with test_bit_acquire() in remove_breakpoint()
and return 0 early if it is not set, so stores to uprobe->arch from
prepare_uprobe() are visible before set_orig_insn() reads them. Keep
mm_flags_set(MMF_RECALC_UPROBES, mm) before the early return because a
filtered-out uprobe in uprobes_tree can keep MMF_HAS_UPROBES set across
an earlier mmf_recalc_uprobes(), and still needs to trigger
recalculation when unregistered. Keep the check in remove_breakpoint()
under mmap_write_lock(mm) so it serializes against concurrent
uprobe_mmap() and covers uprobe_apply(..., false).

Closes: https://sashiko.dev/#/bug/linux-fd7eba34-a37f-4278-b0b4-f3d7e399dfbe
Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/179636412203.1272823.12091423498924657399.stgit@mhiramat.c.googlers.com

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 2c04fa96fcd0..afbd21a8bc39 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1127,7 +1127,7 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 
 	/*
 	 * Pairs with test_bit_acquire(UPROBE_COPY_INSN, ...) in
-	 * prepare_uprobe() and handle_swbp().
+	 * prepare_uprobe(), remove_breakpoint(), and handle_swbp().
 	 */
 	smp_mb__before_atomic();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
@@ -1193,6 +1193,16 @@ static int remove_breakpoint(struct uprobe *uprobe, struct vm_area_struct *vma,
 	struct mm_struct *mm = vma->vm_mm;
 
 	mm_flags_set(MMF_RECALC_UPROBES, mm);
+
+	/*
+	 * No breakpoint was ever installed if prepare_uprobe() never succeeded.
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * in prepare_uprobe() so stores to &uprobe->arch are visible before
+	 * set_orig_insn() reads them.
+	 */
+	if (!test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags))
+		return 0;
+
 	return set_orig_insn(&uprobe->arch, vma, vaddr);
 }
 


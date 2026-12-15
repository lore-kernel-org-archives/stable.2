Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355620;
	b=HK1V8Ct/JWt5EKu3SU2QbO/b0ER8MAYbaqKeQzfm7j7iQqDrWvhgUgtTewQITLjTUy6p
	 Zyfotku+WyFqY1w9ZFTN4btzg56+rUTQjtUxTxq1IBmLV8pxnR6Y859iU48x0cI6+pMc+
	 uDKparUv9ee2/HuFh+vyxq37FiHld3cV8Jy2Qc+Qy3sOv6UYcLIAgjpDVsPmIQ1/lroV7
	 PMNlTRp6kW0kgpa200QbPcAZpa1xEYK5nF8IxRNrusYpzIWWJ5zho468qJ1d42BVeb8sd
	 dsxIUzVHuHphW2ukLmwIYx8Ht12cdjPhYbxYLBSs1lI7XKzonhtdIVHi2rfl+yP2Tow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355620;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oNW41LKER69y0uh98y6apTw+mBe17TRLfbUD/hKiz2s=;
	b=Pie2tBhG3sTmO5JnT8aVOAxsFrZTxWU++MDr/+r4niwRh83c21VAf/mQgRa59NlEGdhC
	 Uzimo3bM1gc5fYvSeGu43Egr6P1oqqsxoORuWXpV8zB8S2tSb3R4ets2LtnuvEOvbJRpj
	 CPI5LeByZVFCLj0Ook4TcNJwn/gGRcJodAjPoADWfM2H9Tf2TCmg/dZvpG0wltNfjavnI
	 uSmDgw6Xv/17tmRDJvat+4qEYjoX/2cElGJ+OGe1ZzhzRq07nGWqeCgwRTV1NXAaCESBG
	 /LO4mcj3vxBKTKNhvv1t4R05YQu1vfTqw4dYPN1+jQe979gPwoGRBl0luSFUPygZiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=srEpCW7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F565606A681
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=srEpCW7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7B71F01564;
	Tue, 15 Dec 2026 17:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355620;
	bh=oNW41LKER69y0uh98y6apTw+mBe17TRLfbUD/hKiz2s=;
	h=Subject:To:Cc:From:Date;
	b=srEpCW7t6cR82s3J2h4k9FrtPUEUEe26lKChqL57x4XkEvmEltEi2dAOYxjJ3DFb7
	 uNcEX4pToCFfnaMkHAhO3Js3cZNLVvh8NvSa65hOEfuZsl3hu3g/sG03OdTpIGBiqA
	 5A8SciRo387j494TMrvaQ4ZMEqwX9t93oZxgtAz0=
Subject: FAILED: patch "[PATCH] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not" failed to apply to 6.6-stable tree
To: mhiramat@kernel.org,oleg@redhat.com,peterz@infradead.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:16:45 +0100
Message-ID: <2026121545-maturely-concur-15e0@gregkh>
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
git cherry-pick -x 26ad5e531d98f084752eca22494ebcd320b9ba04
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121545-maturely-concur-15e0@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637439;
	b=T93ekLC8v+MA7guW/6j3TwD+0MqKVzp5nr77TDGScUsonH+NXhazd9PcCTnO8/qeIjHO
	 J9kiib/cXIAICLtNEtdKYOFOErncg7wmDRcThDf2TH8pL9hoCo61yiy1OGOhV/gicqweW
	 W3UK/TgPZ8qbhNOnr8favdFqJlr0HxvGSrRCm0m631gM+If+NcM/m7EiL/6Vw3AiGqmXz
	 FGUkruMfNnBZJZ+u66pOlx68hCjrvjmCwO/iroWgq6f8WQ9VHzQLTTtByGB/TTBCtzxUp
	 xmDCOy7nba6V3WgwoyqSlndNMfIe0uOtgd8C/CaRiEprU0J36/Utt3jTO/quxBwLhDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637439;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=5OjhpHVpl9kNrgjJjfL7UrTbkWDYI1FnQynzHiW8b70=;
	b=rgNk0kqme+vb/DDwRk8/0CUq2Nibyw/LE2fbHJTXEWT0GSKm+bJ1+LEBfoCkr+DvqRIG
	 6lLrUiA3vmcdvu8mTRNjGHxORYyoGIkZS1p5JNeMvsUsOzCBIfkIaT2QyO+a+45GhUEUy
	 urY2Zl2H2xe2eIJCwEuFwff5GwNDfumZHTOINJARLcpbffvcjuCG/mCOzpIqjJL57Yus+
	 DjQVejmxueu6/XuQb7UvwYNljoyJ9OtA0SolMFjuE+d14AkJansoYfs7d2/h1tbopxJkS
	 GoOsoblAC0BLeuGQO5UlHsyM3AiLy+s8lDUlAN/JwsPHpJRgfocH+AH47RE3+OvPD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vE6SkkbR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zFlwQZX7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD88B606A31D;
	Mon,  7 Dec 2026 09:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD88B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vE6SkkbR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zFlwQZX7
Date: Mon, 07 Dec 2026 09:57:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637436;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5OjhpHVpl9kNrgjJjfL7UrTbkWDYI1FnQynzHiW8b70=;
	b=vE6SkkbRHm45qtAFrK8Y8FzEsAR7xCy7x+s6oqLWvaHtV64dCOG8o2cYj5dulxk+zFOtLg
	y4TDpSA8/9j5opGy51UqPwO4YyTfAjz4tgCrWN1VNeFbLnXZ6sgK8ZVRKjjT9v6NRn21IX
	w7e7yWLXYEoXhs0lPruCNEo3ns1TYNQTzhgCwZ0uJrG9SY6U4XRDeQG68FWICbTLcMA0Om
	Udf/fi/WW7hC7HE4ZTIXgN5TrZBt1tNFvIij7OW54xN53c6LQJdSle3t3+cVcGiOoIz2aA
	4H7j+T/jo9bQY297APQapA96DakImKaIIByqhrNdBTCZfV7mwPMFmGGIFeHvAQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637436;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5OjhpHVpl9kNrgjJjfL7UrTbkWDYI1FnQynzHiW8b70=;
	b=zFlwQZX7DyFjPiuJ55JGHgXahfV4qaqnUOR6XFQjtFmUqfY++Bmyq9LCVvdTpW78W+fVC1
	wZjFkCC3D2mvvMCQ==
From: "tip-bot2 for Masami Hiramatsu (Google)" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] uprobes: Skip remove_breakpoint() if
 UPROBE_COPY_INSN is not set
Cc: Sashiko <sashiko-bot@kernel.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Oleg Nesterov <oleg@redhat.com>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <179636412203.1272823.12091423498924657399.stgit@mhiramat.c.googlers.com>
References:
 <179636412203.1272823.12091423498924657399.stgit@mhiramat.c.googlers.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663743487.2286038.1284650518689823681.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     26ad5e531d98f084752eca22494ebcd320b9ba04
Gitweb:        https://git.kernel.org/tip/26ad5e531d98f084752eca22494ebcd320b=
9ba04
Author:        Masami Hiramatsu (Google) <mhiramat@kernel.org>
AuthorDate:    Fri, 04 Dec 2026 15:02:02 +09:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Sat, 05 Dec 2026 01:01:09 +01:00

uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set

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
Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove=
 uprobes breakpoints")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/179636412203.1272823.12091423498924657399.stgi=
t@mhiramat.c.googlers.com
---
 kernel/events/uprobes.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 2c04fa9..afbd21a 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1127,7 +1127,7 @@ static int prepare_uprobe(struct uprobe *uprobe, struct=
 file *file,
=20
 	/*
 	 * Pairs with test_bit_acquire(UPROBE_COPY_INSN, ...) in
-	 * prepare_uprobe() and handle_swbp().
+	 * prepare_uprobe(), remove_breakpoint(), and handle_swbp().
 	 */
 	smp_mb__before_atomic();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
@@ -1193,6 +1193,16 @@ static int remove_breakpoint(struct uprobe *uprobe, st=
ruct vm_area_struct *vma,
 	struct mm_struct *mm =3D vma->vm_mm;
=20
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
=20

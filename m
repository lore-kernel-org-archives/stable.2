Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424110;
	b=tHxEM6rm7zFezlxUyRCqnsfqFVFNKI0LPlc7Wi43BcCyPYeWXwgyqqeujKtfLLImKb2D
	 s72DiMdV0qrNWfFEdc9f1eCX4lqaYcZr+lYysJE52t6cv5MjucR2yfRM94cp4XRMyG8q5
	 ptARdqzc9y1HH1mKYKHY42PZSEBEqfl52vr+w7X6JVLVcd97eqzY9d6lHjxo7Ei1GSxW9
	 fEFvzR2B3ak3PvGY7Vp8VmdIsAmSC5jmakCi+6hP+SHA28g6EeuZMKrlfKOeC/DRMoMX+
	 3LpIQEjONMm67SF2Ry0WoazWX/jZXqRjcVqwzsb78UjklZKDpUyBY0GwxltFHmeSeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BbRAIK8fePXPT4g636uGNb7pIFU2EUB9KXGg6rigI1E=;
	b=zK0uMbSZsNCdiLj8YP7tt/OFDcNBPq7HOubWE/B6O/AWAvF5gPP9YbVYRYRHboCzi89Q
	 Dgxfx2WnPugrOrpk9TBfJV8z30m/cKoZuQtgL3m+Zu9F4gn4Ip0c0RLJNv0/ey5RJWEXZ
	 zM2OiCjl59/mNdhP4YURoBj+/JSneeusyL4J25DMvpRh9xiQzRjKNR1Dtxh5akcAHicpU
	 4uQSMdRkJRHvqz9hGQNvlYrmG0Rw/vbgoGI4/yXqvrD0Zok9M5ZTC86dVvJjwHqZw5MWq
	 F/k0jH6gNOHn8JJj+SzWHqtzC5MUxlvQ2XsJC9rIpiJdMPh1Sd4mi7S2PywB2eL8cpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPAyTRo5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81722606A334
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPAyTRo5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843DA1F0156D;
	Wed, 16 Dec 2026 12:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424110;
	bh=BbRAIK8fePXPT4g636uGNb7pIFU2EUB9KXGg6rigI1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KPAyTRo5aI4FmtANRoY4Xg1vX1POuu/huUsliL016FJ00dGoLxjByBtCbpe7m71TN
	 m2MsLlDtl1QB9pZTBHkIGVpGgJVYPduaKtCusMs4MKPkIKAYWxGCuGQAtRZ6QvbPZ0
	 rUQyFk+O+s+pZkK2lUMze2zBITyd/Kz8kM1koyLES+hU5rcy9C+coxKIU7ZYLK3Wi9
	 Bej8S9HVbsbsIjUQlgK4Q+71IRE/f9nAqP2VW936SmemgH3CrYzoO14HF2pu+Vz8o0
	 1V5GpBx8o45bzNo7ej6FCnAfFM6ZRbBvyX8rn4ghe1ooumzZGTzRIcG/mpWbewcZ1v
	 EFU/Ex+OJjbNg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
Date: Wed, 16 Dec 2026 07:28:28 -0500
Message-ID: <20261216122816.2838796-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-autograph-coat-a6d3@gregkh>
References: <2026121544-autograph-coat-a6d3@gregkh>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit 26ad5e531d98f084752eca22494ebcd320b9ba04 ]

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
[ sashal: Adjusted context for set_orig_insn() taking mm instead of vma and set_bit() replacing mm_flags_set(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/uprobes.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6201f9bb02254..9e81757d8094e 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -936,7 +936,7 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 
 	/*
 	 * Pairs with test_bit_acquire(UPROBE_COPY_INSN, ...) in
-	 * prepare_uprobe() and handle_swbp().
+	 * prepare_uprobe(), remove_breakpoint(), and handle_swbp().
 	 */
 	smp_mb__before_atomic();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
@@ -1000,6 +1000,16 @@ static int
 remove_breakpoint(struct uprobe *uprobe, struct mm_struct *mm, unsigned long vaddr)
 {
 	set_bit(MMF_RECALC_UPROBES, &mm->flags);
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
 	return set_orig_insn(&uprobe->arch, mm, vaddr);
 }
 
-- 
2.53.0


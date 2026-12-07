Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637440;
	b=OM1KU4ROaoLsUgEDyd463PuR/XcN5FxQTYr2oBxC3fzAQS3NV7L4UwMcTywppASFMR92
	 GpsdUAVOq6tSW2SY34tnUCrtA2kUt0+oILtrkr3fpO3csHDw4Eg1+ErWl//76On875rFg
	 TYadNFk71yV54IkBvXyipFoQ1QdGGpZLNWBb4Uz2ZnpR4fkR9sucy18MSTsSdk5laV6yu
	 PkzHjJzolDYKLS+uh3zdVDdT7qbiCT7nU3RSW+zQBRqfoVY6mdprYhG1iA3a54NEaLj2x
	 gSnWsOhoKq2y1C9PZ4bslK8O69OLwdLSKZc0W03neOJb/dQRZQurdpaXzAERY+vz6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637440;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lvl6jFuvXbbdJP7ayzifvE8PHJdf1ADyMPexZ4iwMPw=;
	b=sCpLEYZxK8M/l1dNBmA5SxMksFym7X94cOQ5jYJZUgQ7qES+LnUn2aSj0eKDbN6cUFvK
	 25xO2FCI2wpmYH8cwO67h16Q6CFxm9AQuUE0HvnlBbR+woowWNOh2SKT2YANGNskE5e39
	 BI1Oavm5qo+068BevZWZhvARmeE/hD/cfDhJ1Z/3BSb22mM7XEStdTkuMvMmb+LBrxl8K
	 pMlVqzWxkZJHFULmpuhwuWWHaEH0BNOz5dO4+Zy2lF9/zP7cKhzCTZBO0JG81WL0c3Di6
	 GHG2TINcrqHccWnr48dDAcJiUwVkHjgw9KPh+u7JZuA3xewUC6jxk8uOcngwByQrDWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpNy58E+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CRUc0O8G;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111B2606A31F;
	Mon,  7 Dec 2026 09:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpNy58E+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CRUc0O8G
Date: Mon, 07 Dec 2026 09:57:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637438;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lvl6jFuvXbbdJP7ayzifvE8PHJdf1ADyMPexZ4iwMPw=;
	b=gpNy58E+Vfgubr8YcXN57oEqWX7MoZzVkcDKT6YtOviwLtspeBEUv4cVM4uo7MhhF1aVQG
	C+THYoELAAY5/a4roHiRg9Be1v0i4cud0PI/UuMlVh/k5oFERkjjBBjE92Pt5oYGzOrpoN
	N7jIs6otnLBV/1bOWMVo9w8brwWgnZNHLdv6/JvtU2Xg1pN34L/+xNOrVuYpEnqp0TrTUl
	Sl4kE3hknifmAYEV8KaTmdJ9H6ON9dT4SdOfYAtu+wmQQzPwRbH7tz3SJqt8QbmwW7Aqi/
	LAItO8bqSZDCVmxdQkQkLIYqiR6EvqdwWFoX7+lwBOthsvknDB8huBHGIAdW2Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637438;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lvl6jFuvXbbdJP7ayzifvE8PHJdf1ADyMPexZ4iwMPw=;
	b=CRUc0O8G/5OteMgXqqo5jUfpn9fZRHOWuzLHHj+5SnVKp7NvrqTyqGjqCMYl3uBf5Eu14j
	g6x8mFLPNFD9UyCg==
From: "tip-bot2 for Masami Hiramatsu (Google)" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] uprobes: Add missing read memory barrier in
 prepare_uprobe()
Cc: Sashiko <sashiko-bot@kernel.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Oleg Nesterov <oleg@redhat.com>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <179636411309.1272823.9341041910865477849.stgit@mhiramat.c.googlers.com>
References:
 <179636411309.1272823.9341041910865477849.stgit@mhiramat.c.googlers.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663743647.2286038.6085351374757961344.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     5dacbe2d94faa2bf32c2b577f8536873ad1ea6da
Gitweb:        https://git.kernel.org/tip/5dacbe2d94faa2bf32c2b577f8536873ad1=
ea6da
Author:        Masami Hiramatsu (Google) <mhiramat@kernel.org>
AuthorDate:    Fri, 04 Dec 2026 15:01:53 +09:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Sat, 05 Dec 2026 01:01:08 +01:00

uprobes: Add missing read memory barrier in prepare_uprobe()

prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN to
serialize concurrent callers (for example, register_for_each_vma() and
uprobe_mmap()). The writer populates uprobe->arch, issues a memory
barrier, and sets UPROBE_COPY_INSN in uprobe->flags.

However, the lockless fast path at the start of prepare_uprobe() tests
UPROBE_COPY_INSN and returns 0 without a paired read/acquire memory
barrier. On weakly-ordered architectures, a concurrent caller taking the
fast path can observe UPROBE_COPY_INSN set while subsequently reading
stale or uninitialized fields from uprobe->arch (for instance,
auprobe->bpinsn in ARM's set_swbp()).

Use test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) on the fast path
of prepare_uprobe() and switch the writer side from smp_wmb() to
smp_mb__before_atomic() before set_bit(UPROBE_COPY_INSN, &uprobe->flags)
to form a standard release/acquire pair. Also convert handle_swbp() from
test_bit() + smp_rmb() to test_bit_acquire() for consistency.

Closes: https://sashiko.dev/#/bug/linux-68084e34-bdf9-4e4a-8740-e4208f044e15
Fixes: 4710f05fd146 ("uprobes: Fix prepare_uprobe() race with itself")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/179636411309.1272823.9341041910865477849.stgit=
@mhiramat.c.googlers.com
---
 kernel/events/uprobes.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index c47b1ee..2c04fa9 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1101,7 +1101,11 @@ static int prepare_uprobe(struct uprobe *uprobe, struc=
t file *file,
 {
 	int ret =3D 0;
=20
-	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags))
+	/*
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * below so stores to &uprobe->arch are visible to callers.
+	 */
+	if (test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags))
 		return ret;
=20
 	/* TODO: move this into _register, until then we abuse this sem. */
@@ -1121,7 +1125,11 @@ static int prepare_uprobe(struct uprobe *uprobe, struc=
t file *file,
 	if (ret)
 		goto out;
=20
-	smp_wmb(); /* pairs with the smp_rmb() in handle_swbp() */
+	/*
+	 * Pairs with test_bit_acquire(UPROBE_COPY_INSN, ...) in
+	 * prepare_uprobe() and handle_swbp().
+	 */
+	smp_mb__before_atomic();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
=20
  out:
@@ -2754,18 +2762,14 @@ static void handle_swbp(struct pt_regs *regs)
 	 * TODO: move copy_insn/etc into _register and remove this hack.
 	 * After we hit the bp, _unregister + _register can install the
 	 * new and not-yet-analyzed uprobe at the same address, restart.
-	 */
-	if (unlikely(!test_bit(UPROBE_COPY_INSN, &uprobe->flags)))
-		goto out;
-
-	/*
-	 * Pairs with the smp_wmb() in prepare_uprobe().
 	 *
-	 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * in prepare_uprobe(). Guarantees that if we see UPROBE_COPY_INSN set,
 	 * we must also see the stores to &uprobe->arch performed by the
 	 * prepare_uprobe() call.
 	 */
-	smp_rmb();
+	if (unlikely(!test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags)))
+		goto out;
=20
 	/* Tracing handlers use ->utask to communicate with fetch methods */
 	if (!get_utask())

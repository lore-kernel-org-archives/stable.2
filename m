Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738870;
	b=X85Y1+4lBy5riM/bx6nXTi11yV+N3177PPVUNedM3rT190mn89ceG4fyN3phresdjFMS
	 1PH+GhlGe6e0V/kZB29n1jeWUsQFCpGobEjebWquGtmqv2Ln0eSxmN2wpcsdHEVW/3PLE
	 lLrSjpt6o9U7lKNxf8OvvZVbCOaNSkUfxZifQ62BytnnekiHjPC5fzvGuL6mbBJs0l5ew
	 DysveBQ8WOf4/AMaotBm5XP6Y0F3nHyvNswpruBcARapXLUmXlMtL4QetPKkB4bjYeCJX
	 WOo8zsfiL66cZCxq3TibrSHAs/2i1W7Kx2lnFtDNR9EiuD5zVJVK2bf7xC7qsvPVlZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738870;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3J60wFpASKOcSl82VbxB/SPl6rAOyoJ01eOfZfX1hjo=;
	b=vRRuYbKCHPgJSm2uvWoPsPPueLFKZjUQZXj8gAKi6cltASKn4r6dHt8fEqVqhqA+6YV3
	 bxZUWT1lGIaykB26icqbU38nYvnUNvCYNvEo1BX9sDCca8Z8Ek2E+J197OLCjaDkqOAyT
	 ncmNWRAp9/BS1jAYnBaKkJ6/+FmGZf0GcO5oxdjhn9SzI0o4ihMWjeNqWDw/j9Ls0owfm
	 /G3q+KwI7HoAW27ara2IQmU79DYlfJr/K30gv/fGL8V23TIlGGuQa1uENEZPrKziqWfRG
	 JB4OC5QFk04yAxGAYYiWKGYicvQor4Nd4qRuoH3Kys9nBwMyOLB7qlm1EzU6WTZmfyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="CkBaRa/u";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3otWZvwj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539ED606A686;
	Tue,  8 Dec 2026 14:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539ED606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CkBaRa/u;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3otWZvwj
Date: Tue, 08 Dec 2026 14:07:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738865;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3J60wFpASKOcSl82VbxB/SPl6rAOyoJ01eOfZfX1hjo=;
	b=CkBaRa/u7w2b5j4n8g0FPx/QZ7VD8I02AoFJeDio5tHpp2Nmf8wYfeM85OW5RvdSqH3FE5
	kmC+kl/wwXB1EzZbgUTzVXwUud8ZDOLZUNAxkPMH59+H/vAz9B8lN8sRigIRhgbVSSviSP
	1QScG4oNaqj+HjJV6K6ZLxEEdL6shpVLvUR+2T+EWsr8d3s1hgShaG5fPmLGkeyIdsoKDG
	TaAhgUovn/cm+h6TaB20lHt6fv8Vnqpm81hiVefLJMGSLcyR220K7bsmrqF9rpJuE4GMkq
	iqedEG+2+gN1kduwUJXyZMooQtbWT6NDQECEK2jGUziN7AQqhaP2mxr+C0aKsw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738865;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3J60wFpASKOcSl82VbxB/SPl6rAOyoJ01eOfZfX1hjo=;
	b=3otWZvwj0ox8tE8bvWojOmfi7d+JkW8oMQqbYcu2fNR+mBiGr7Udo4oATM+X4eGOoD4WkE
	L6v/hjkF0Denk8AQ==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Do not divide by zero active CPUs
 of a root domain
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C46cf3d11435498c167e87c1e402c6ab2522f71ab=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C46cf3d11435498c167e87c1e402c6ab2522f71ab=2E17951150?=
 =?utf-8?q?75=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673886396.2286038.10191372214574011622.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     a1c968bb807920de58deaab75fc2be7fe1fb327e
Gitweb:        https://git.kernel.org/tip/a1c968bb807920de58deaab75fc2be7fe1f=
b327e
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:01 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:04 +01:00

sched/deadline: Do not divide by zero active CPUs of a root domain

__dl_sub() and __dl_add() divide by their cpus argument. Most callers
pass dl_bw_cpus(), the number of active CPUs of a root domain. That
number can be 0, and the division then traps.

Commit daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl
tasks") added extra_bw, the bandwidth that deadline tasks can reclaim
on a runqueue. A change of a root domain's total_bw is spread over the
extra_bw of its active CPUs.

During hotplug, a CPU sits in the default root domain, which can then
have no active CPU. This lasts from the rebuild in
sched_cpu_deactivate() to the offline, and from the online to
sched_cpu_activate(). A debugfs write to the runtime or period of its
fair or ext server divides there. A write of the current value passes
admission in the window. In 8-CPU VMs of v7.4-rc2, a loop of such writes
oopses at the first offline and online:

  Oops: divide error: 0000 [#1] SMP NOPTI
  RIP: 0010:dl_server_apply_params+0x335/0x380
  Call Trace:
   sched_server_write_common.isra.0+0x1c0/0x260
   full_proxy_write+0x58/0x90
   vfs_write+0xcb/0x550

By reading, two other paths would divide by zero:
- inactive_task_timer(), for a task that left SCHED_DEADLINE or died,
  if its CPU went offline.
- sched_setattr(SCHED_DEADLINE) on a task asleep on an offline CPU,
  with admission control off.

Fix this by changing total_bw alone when the root domain has no active
CPU.

With this patch, the reproducer survives 20 rounds with no warning.

Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/46cf3d11435498c167e87c1e402c6ab2522f71ab.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/deadline.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 61b6a6d..c06b201 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -181,18 +181,25 @@ void __dl_update(struct dl_bw *dl_b, s64 bw)
 	}
 }
=20
+/*
+ * Spread a change of total_bw over the extra_bw of the active CPUs of the
+ * root domain. @cpus is their number. With no active CPU, as can happen
+ * during CPU hotplug, change total_bw alone.
+ */
 static inline
 void __dl_sub(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
 {
 	dl_b->total_bw -=3D tsk_bw;
-	__dl_update(dl_b, (s32)tsk_bw / cpus);
+	if (cpus)
+		__dl_update(dl_b, (s32)tsk_bw / cpus);
 }
=20
 static inline
 void __dl_add(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
 {
 	dl_b->total_bw +=3D tsk_bw;
-	__dl_update(dl_b, -((s32)tsk_bw / cpus));
+	if (cpus)
+		__dl_update(dl_b, -((s32)tsk_bw / cpus));
 }
=20
 static inline bool

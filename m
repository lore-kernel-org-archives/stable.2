Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640137;
	b=v/EM9+mFNZfORxEG+IAEgB4Th5Vt8Zu/VqjDvCo7Z/aRhYHvTHkRy+mF0GaEG5H/EH3O
	 HlLsmJd10/hB4L7bpsm3fI1JTVVGL3s9wj5eaT6YnKo9F6aQPbC+FD4mEcmHEtMK55628
	 kHXA31xQ2OXKxSmTF+mK6LmEaiqK2vB+nheIFwo6PaofZLGFXWiObdB+KyGaWhlXwUZIt
	 +jqcppFIWE5hwwDtWYf51c6t3oaSqpPKZxc1nRpbrWo/eI850WOAk+ro3X6UFZFQKZ65c
	 1nCX+tM8upBS6GmKKk0cNiqM2C0846cgtEththM0reSUXZuypTIRUHuyH18tlzUp7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640137;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Ti16ZFcJ8/vVo61JOa4ISTs6GHBNl5xChWDkkfrbpo0=;
	b=2L//3VYJzik3RC5uF6YbqmTvphyNjTrEHxsdM1Cdrx3MCm/iNiT11BuX5m4J/3SvFiJF
	 UB/IIH+ig9U4q4X8iQf/EXE/2PyAGdX0MVGOv6dVnYgU5bVmOrvUUFeIuBP5RXWAFHb6B
	 cJag25qihIlbk9L4BTvzvLySKhUwDv+vkOUxeMj2xk0LPBcwQ3EeNwkt6zkXpj1sAnj7v
	 /SpvchMO4N2D8g/+7oKezXi1dtRtvdKav8SuR4tW3/luH8/0WCFzVQheLn2mBbFuk5+DL
	 Rd2xzsmD5/3H7hG4LLYBRBox3umt7QsLr9mssrmn0QAxaSCw3276qyssk8ayFanriaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="URK0UKc/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gwb7lfHY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C94606A330;
	Mon,  7 Dec 2026 10:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C94606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=URK0UKc/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gwb7lfHY
Date: Mon, 07 Dec 2026 10:42:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640135;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ti16ZFcJ8/vVo61JOa4ISTs6GHBNl5xChWDkkfrbpo0=;
	b=URK0UKc/4afh6rwhLT3XEDmNVj1kCZ7REtRzd7FURlsEuqa+uhgvjULjtMi+pvwunGvuST
	jj039rwJ4dWgSV4RN1G7UUY7N6YStBJeK2TlUQohQlDZfrUcL/bS5BGmc5UFGSo2qKAKRu
	8QLcQMT+oJGkHQhQ4kyLELDt9u9UHruy3e74PMdqKph9Ho4SmGlfzHcyTggaDZpBvCT5Tw
	VMAYY/SEIDD13A8KzdBpgTAXSRWUDnmCOv/FZqGvSB34ZVjiQV7yat0gubZkY4Jp2TXLfg
	52uMlMJhxZRLRBIbQZwtjI4tBPUBz3e3vdE01Y833grXAgjLBRf4YZqJ0Mz5/w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640135;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ti16ZFcJ8/vVo61JOa4ISTs6GHBNl5xChWDkkfrbpo0=;
	b=gwb7lfHYPlVtA9VGUxMJsp5+oYITwhuFi/KA+Niik4dn1vqpuNbuiLVwt873yA7N/h47EF
	8kdPnYFHSvJAbwBg==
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
Message-ID: <179664013382.2286038.18043511401875583367.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     71dd99104e487a90dd6fb450fc61eb0a737200cc
Gitweb:        https://git.kernel.org/tip/71dd99104e487a90dd6fb450fc61eb0a737=
200cc
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:01 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:32:12 +01:00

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

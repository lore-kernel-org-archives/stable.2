Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738863;
	b=ECgTRIT4ILujsQewYPPCIT6PsdBMA1gTEVQ8ZqBHo1CmLGCqt1NU5x3cPv4auNLBaQj8
	 ocACgVbO5UD5Y/FoyJQNUqlEjfVHNKfs2FzC+isZX0eW4ZUBKRizJDbd/+vUiXl1BJwW7
	 oaUu/1kKJNrC7dclH6cMAitu5ZAWFcs87quyQg6U1F2AdGxqMT0YFEpN+OtYVlsjs5l96
	 UCwjtzHZKi/KfIPv1Vvj+Y5ReoE4kCPT4PjqiMbbparyTY+Kq7xi+dGrEe/jukH6ui+7W
	 PzgrBxY49Syl6lqxk4my9QHQqStRm4WL0YXQlXqyHyVKopY1pMOeFDW4C/k2kVyacvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738863;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=2QKbttqurtGiyPX79+EsZSR+iXG+j37NnZqkBQlPBFw=;
	b=He5shrQiKlNvRTsqBfZ4Rk7HkK8pKXof7jVqM9R4FjlXk0yaBUctKdiFVHF/wkqQq/fj
	 Irz/iHAw4vFff4gorQMtOI09mthXWlcmMGauLiUYUmm+PX8qpz3ZFRmPqdAlrAH0C7SAl
	 MNb7tgZN7jz+LWruIcnkgWBhRYnwBTBLnO6FJjDuMWomnaeyCNjz1sFwH6G5/aHMHcgnt
	 8NOHmwFCnCkYUAwIgtzhHxFzhmjBg5TNkR8rhYu3zho5rtjGKOpsWjWcaYgBaOLSWDb7Q
	 CdP8K/stVmb5hIAOosACgrBFvEcz/0nHsARr3BB6bnOxZU7Eve4O4gePktEET76tl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KuSAoH3i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=94KVc5qw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3185160A3812;
	Tue,  8 Dec 2026 14:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3185160A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KuSAoH3i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=94KVc5qw
Date: Tue, 08 Dec 2026 14:07:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738856;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2QKbttqurtGiyPX79+EsZSR+iXG+j37NnZqkBQlPBFw=;
	b=KuSAoH3i/d3bLEyw68jJr4ldZiTDegAIpULGcS4mRy7yjMnUd4ZDVXXVgdffc96QdS8fuL
	/PQIl9c2JL/oBHMxOsojq7Fv+XCcJSRW9YKuOUp4aNVDPGnQ/0Fg7Brsjk1FdflFxFm5H2
	wg8TH3qdapKJX5Mgn9z/7itFcN8a6X6Tipw/Q44nKaZ8ml/KQSQpl2BEgynMTpOQ8trAhh
	QN2Mi/LrA7HiFVJlPtK2DdZTRjEXc7/xb3lS9GfZTSxw3LKkH2JM5q+Q4ky3fJgNOwGDgF
	EDTnh2fQive6LU1Sb0GQ5UZTbFY7eIys++lO5WidcigzrDET2TG7IAFniGI6Lw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738856;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2QKbttqurtGiyPX79+EsZSR+iXG+j37NnZqkBQlPBFw=;
	b=94KVc5qwrRE+XXesOD3qWxNl94XESn+G45//18r1/xdiXRMbGfI2YT9E9XykNtdVQsU524
	tYawSjPtbJkq5sCg==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Fix an overflow of the 0-lag time
 with long periods
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Cd975f317a4f9f79d2300b68ad76664755459ba36=2E1795181?=
 =?utf-8?q?168=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3Cd975f317a4f9f79d2300b68ad76664755459ba36=2E17951811?=
 =?utf-8?q?68=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673885410.2286038.12601171638099393213.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     155b9a1bced56c31fa0746c8da31dd3290af1478
Gitweb:        https://git.kernel.org/tip/155b9a1bced56c31fa0746c8da31dd3290a=
f1478
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Fri, 20 Nov 2026 08:33:32 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:04 +01:00

sched/deadline: Fix an overflow of the 0-lag time with long periods

When a deadline task blocks, task_non_contending() computes its 0-lag
time:

  zerolag_time =3D deadline - runtime * dl_period / dl_runtime

A task that ran at its reserved bandwidth would use up its runtime left
at that time. Until then, the task still counts in running_bw. A task
that leaves SCHED_DEADLINE also keeps its bandwidth in total_bw until
then. This comes from commit 209a0cbda7a0 ("sched/deadline: Improve the
tracking of active utilization"), which adds the inactive timer of the
GRUB algorithm.

The product runtime * dl_period is computed on 64 bits, then divided as
an s64 by div64_long(). With a period of 4s, it passes S64_MAX once the
runtime left is above 2.3s. The default limit on the period is about
4.2s, so no sysctl change is needed. The quotient is then negative, and
the 0-lag time lands after the deadline.

On 32-bit, div64_long() also truncates dl_runtime to an s32. A
dl_runtime above about 2.1s then gives a wrong 0-lag time too. If root
raises the period limit, a dl_runtime that is a multiple of 2^32 ns
would divide by zero. This was found by reading.

The bandwidth is then released seconds late. Until then, the root domain
refuses deadline tasks that would fit. In an x86-64 guest, a task took a
reservation of 3.1s every 4s, then went back to SCHED_OTHER at once.
Another task asking for the same reservation got EBUSY for 5.95s.

Fix this by multiplying on 128 bits with mul_u64_u64_div_u64(). Its
operands are unsigned. So take the magnitude of the runtime, which is
negative after an overrun, and add or subtract the result. With the fix,
the second task got its reservation at once.

The quotient must still fit in 64 bits. On x86-64, mul_u64_u64_div_u64()
traps with a divide error otherwise. After a change of parameters, the
runtime and the deadline stay those of the old parameters until the
next period. The 0-lag time uses the new dl_runtime and dl_period. So
the runtime left can be far above dl_runtime. For example, root can
raise the period limit and give a task 150s every 300s. The task can
then shrink its runtime to 1024ns. Before the division, compare the
runtime left with the runtime that the parameters give until the
deadline. If it is larger, the 0-lag time has passed, and the bandwidth
is released at once. Otherwise, the quotient is at most the time to the
deadline.

The new helper dl_time_to_zerolag() computes the 0-lag time, with one
return per case.

A negative runtime is an overrun. It lasts at most about a tick, unless
the CPU stalls. A vCPU preempted on the host can stall for seconds. Say
root raised the period limit to about an hour, and the task has a
dl_runtime of 1024ns. A stall of a few seconds then pushes the quotient
past S64_MAX. The 0-lag time would be centuries away. Release the
bandwidth at once in that case. This was found by reading.

The params_switched_asleep and params_shrunk_long_period cases of
deadline_bw_test, added later in this series, test the check of the
runtime left. No case tests the overrun, which needs a stall.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilizat=
ion")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/d975f317a4f9f79d2300b68ad76664755459ba36.17951=
81168.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/deadline.c | 80 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 71 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index d0ce972..8bdd7e4 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -345,6 +345,76 @@ static void dl_change_utilization(struct task_struct *p,=
 u64 new_bw)
 static void __dl_clear_params(struct sched_dl_entity *dl_se);
=20
 /*
+ * Return the time from now to the 0-lag time of @dl_se, or a negative
+ * value if the 0-lag time has passed.
+ *
+ * The 0-lag time is when a task running at its reserved bandwidth would
+ * use up the runtime it has left:
+ *
+ *   0-lag =3D deadline - runtime * dl_period / dl_runtime
+ *
+ * Example: 30ms every 100ms, blocking 10ms into its period with 20ms
+ * left. 0-lag =3D 100 - 20 * 100 / 30 =3D 33ms. From there to the deadline,
+ * 30% of the CPU is exactly the 20ms left.
+ *
+ * The product can overflow 64 bits, so mul_u64_u64_div_u64() multiplies
+ * on 128 bits. Its quotient must still fit: on x86-64 it traps
+ * otherwise. Usually |runtime| <=3D dl_runtime and the quotient is at most
+ * dl_period.
+ *
+ * Each check compares against the bound scaled by dl_runtime / dl_period.
+ * That quotient cannot overflow, as dl_runtime <=3D dl_period.
+ */
+static s64 dl_time_to_zerolag(struct sched_dl_entity *dl_se, struct rq *rq)
+{
+	/* Time to the deadline. Negative if the deadline has passed. */
+	s64 left =3D dl_se->deadline - rq_clock(rq);
+
+	if (dl_se->runtime < 0) {
+		/*
+		 * Overrun: the 0-lag time is after the deadline, by the time
+		 * needed to pay the overrun back at the reserved bandwidth.
+		 */
+		u64 overrun =3D -dl_se->runtime;
+		u64 room =3D S64_MAX - max(left, 0LL);
+
+		/*
+		 * overrun * dl_period / dl_runtime > room: the result would
+		 * overflow s64. The 0-lag time is centuries away, for a
+		 * negligible bandwidth. Release it now.
+		 */
+		if (overrun > mul_u64_u64_div_u64(room, dl_se->dl_runtime,
+						  dl_se->dl_period)) {
+			return -1;
+		}
+
+		return left + mul_u64_u64_div_u64(overrun, dl_se->dl_period,
+						  dl_se->dl_runtime);
+	}
+
+	/*
+	 * Runtime left: the 0-lag time is before the deadline. It has
+	 * passed if the deadline has.
+	 */
+	if (left < 0)
+		return -1;
+
+	/*
+	 * runtime * dl_period / dl_runtime > left: the 0-lag time has
+	 * passed. The runtime left is more than the bandwidth gives until
+	 * the deadline, as a wakeup would find with dl_entity_overflow().
+	 */
+	if (dl_se->runtime > mul_u64_u64_div_u64(left, dl_se->dl_runtime,
+						 dl_se->dl_period)) {
+		return -1;
+	}
+
+	/* The quotient is at most @left here. */
+	return left - mul_u64_u64_div_u64(dl_se->runtime, dl_se->dl_period,
+					  dl_se->dl_runtime);
+}
+
+/*
  * The utilization of a task cannot be immediately removed from
  * the rq active utilization (running_bw) when the task blocks.
  * Instead, we have to wait for the so called "0-lag time".
@@ -417,15 +487,7 @@ static void task_non_contending(struct sched_dl_entity *=
dl_se, bool dl_task)
=20
 	WARN_ON(dl_se->dl_non_contending);
=20
-	zerolag_time =3D dl_se->deadline -
-		 div64_long((dl_se->runtime * dl_se->dl_period),
-			dl_se->dl_runtime);
-
-	/*
-	 * Using relative times instead of the absolute "0-lag time"
-	 * allows to simplify the code
-	 */
-	zerolag_time -=3D rq_clock(rq);
+	zerolag_time =3D dl_time_to_zerolag(dl_se, rq);
=20
 	/*
 	 * If the "0-lag time" already passed, decrease the active

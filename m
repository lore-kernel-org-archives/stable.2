Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738880;
	b=as6n7EvLRve/qaq/KDUTm4ddaDxfg0TF1Jgy+KWQQfkaGsttpuscAjzuvTwCuTRKqGyL
	 aIrtCxamCjL5Sw0nzjCkBuKh/SItS+B4ciOfTyW/+9gLv+bWhDt1GAP0aXP/7Tffwm4FF
	 oV5FVhgvgciypQNlsCx79Lgae6RrHkRaVejZ9ahYzt+jr4+0JM0+K7HztqY7dFCrFOhYK
	 2G+TB1rN1D7W/Nr/kuJHYTdbhXvfB6eULcXiqqK94BXk6yc+Y7nd53oJaEmXtyAmGdAR2
	 Whh27RjIqEp3b6FM7wAt+uho0i4tiTc2vQ7HbBR/hPGh3RX80bBqg6+bFJzYg+1+mVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738880;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qSSeEuQnEzr9J90/PzcQVMqt/HDZw67nxy0u4MW6SDc=;
	b=bwiHx3+BoBtwtQZfuZcmWs2nEZkxzE6ObByunCAH0iU8kobOcghGjgDne33x9mTP12S0
	 XUMnHK5r/JpP+p2j5awLGtPhvhT0S5o/G2TMfZfcmRzsCKph1pIAgiYsMZxFpWy0yfP9e
	 PutjVBdlHgJnmBOx/9D/UfEZyfMIpVy1z6RfdCO9J8uvlKMNJCE+LueBoZ/Vv0Kqk+tfF
	 bifUVOvSRTqXZ0qVxZjXs+Qo8mabKp8jWheyIkzGsDc+z0SeuqinSmvZUO03/TtBQEsRt
	 +ibrT8MdjzqQP3zuJ9NdSlujUy0mKmpzO1jxTtAI9VycnHLxY0V8HCpQT1RN8/TX4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RPiXCVKB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tHcFXqJP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFCB60A5BCF;
	Tue,  8 Dec 2026 14:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBFCB60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RPiXCVKB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tHcFXqJP
Date: Tue, 08 Dec 2026 14:07:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738869;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qSSeEuQnEzr9J90/PzcQVMqt/HDZw67nxy0u4MW6SDc=;
	b=RPiXCVKBUgNNnDvgh5Cu0ZJiSByYwgkhk3Ba92ya+P3TFxzz9byAmWa3UQkWgP8ldulvHK
	zl/fDEK6cOqx/VPKhDvRaB9BWdt4BlqybY30s3NLZIfNqm5zMDNi7jJRC3JgVzqIp9Wlyd
	gjRaY3ggx4m25d6dQLsR1+kc6dmA1DaWROVflxEoj8yp1qaxui3L2NUBHBa5QImRx0McPM
	uwYVahtdc4XPgTNkIViNaHUXLvwEim5W2Kta0ByjKO9a32rKqdRdgapTzBtXiy7Bz9yI/b
	T/GEb3KO7mDtkUc+uXZDpvJbynWzdwgThE1XmqN4eqjSrynyq1oxffI5JuQlOQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738869;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qSSeEuQnEzr9J90/PzcQVMqt/HDZw67nxy0u4MW6SDc=;
	b=tHcFXqJPf7i1/qCyE3ALhW7a0n8+Is6HJo95V4iX997TwO6WSMMgSYja+l1egXqSmDehYz
	r8bHy+CACAlhHYAg==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Do not admit bandwidth for
 parameters that are kept
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Cab5b150fe61d5db767aa98f1b1255661ad5de333=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3Cab5b150fe61d5db767aa98f1b1255661ad5de333=2E17951150?=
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
Message-ID: <179673886725.2286038.12580766854270419280.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     c2aab16e38e4b2be88c75c806d62427e503913bf
Gitweb:        https://git.kernel.org/tip/c2aab16e38e4b2be88c75c806d62427e503=
913bf
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:06:59 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:57:12 +01:00

sched/deadline: Do not admit bandwidth for parameters that are kept

__sched_setscheduler() runs the deadline admission test on a request
with SCHED_FLAG_KEEP_PARAMS. But the task keeps its parameters: the
call skips __setscheduler_params().

Commit f4dddf90d58d ("sched: Skip priority checks with
SCHED_FLAG_KEEP_PARAMS") made sys_sched_setattr() copy the task's own
parameters into such a request. Then the priority checks pass.
get_params() copies them without a lock.

Another call can change the task's parameters before
__sched_setscheduler() takes the runqueue lock. The request is then
stale, and dl_param_changed() takes it for a change. sched_dl_overflow()
would put the stale bandwidth in place of the task's own in total_bw,
and in this_bw for a sleeping task. But the task keeps its own dl_bw.
Its release at the 0-lag time takes that dl_bw, and the difference
stays behind.

Fix this by skipping sched_dl_overflow() for SCHED_FLAG_KEEP_PARAMS.
There is nothing to admit for parameters that are kept.

Found by reading, after the Sashiko AI review of this series raised the
boosted case of the previous patch. Not reproduced: the parameter change
must land inside that window.

Fixes: a509a7cd7974 ("sched/uclamp: Extend sched_setattr() to support utiliza=
tion clamping")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/ab5b150fe61d5db767aa98f1b1255661ad5de333.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/syscalls.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 8c7960c..02218b8 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -708,8 +708,16 @@ change:
 	 * of a SCHED_DEADLINE task) we need to check if enough bandwidth
 	 * is available. Keep this check last. If a later check failed,
 	 * nothing would give back the bandwidth it reserves.
+	 *
+	 * With SCHED_FLAG_KEEP_PARAMS, the task keeps its parameters, so
+	 * there is nothing to admit. Such a call changes other attributes,
+	 * such as the utilization clamps. A deadline task does not use its
+	 * clamps, but keeps them for when it leaves the class. The
+	 * parameters in attr may also be stale: sys_sched_setattr() read
+	 * them from the task without a lock.
 	 */
-	if ((dl_policy(policy) || dl_task(p)) && sched_dl_overflow(p, policy, attr)=
) {
+	if (!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) &&
+	    (dl_policy(policy) || dl_task(p)) && sched_dl_overflow(p, policy, attr)=
) {
 		retval =3D -EBUSY;
 		goto unlock;
 	}

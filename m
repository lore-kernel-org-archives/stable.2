Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640140;
	b=G83BBEchgbHz97sM8LeqoXFi8V9dvAUKewC8Hus9BR+17t1eUtaZxjNZ8EJKsHzccaZo
	 /SgSwc2xicAq6zy5S8ToORsvGAU5UxG34hhxJNMaoz1pMU1YSnD5i81MOtsaccEvnJemo
	 Ka6yL3nmy1xHA+LNjFDx26DrhdA0H/sZZ2envrZ3aWdJMFGdckYAt8IwRO7uPwOJvkuqc
	 JV7+l4h2DoemQ5pnT3XTKYeUU0ww33tmokig/mEd6jYY5ttUyaymznKjgIGoZqybTsNfK
	 WAVKnT3O0c8hIO9kvxbsrSZBeXqxNxkwuA80nLO3GH33s5n7abihL5sVNz1Y1y6/syg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640140;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=SYqAv0aYYtxVwYrTZuckHC/LBbsbPywWQbQBPwrSjuM=;
	b=lDvfWEI0MJYoLobRMO45XnggTHHEhBY8g/RhT+XCBPhbL2NJDxFFWxLlRHeJ9mdKKvo2
	 W3ZLRddtm9Ko2M19LCfbtwuzbaElqJD4+gNrbZ3xTiVJpuMUeQsLGCXF1sLPuNBwFjjjh
	 IunBjeYEECp9uIC69/OXEwhQU21ufTMa2ESi35T7hEuCAY/sJfHUvUEOcv32OZEzhHQW/
	 WG3xqKoUSVpuCKH/86WThCT0geikK2TXCPrTB++dtLARPCSGHDKkTeSo3GLvaFaLnG5jc
	 CW7Jpk8I5lC68JHy09xzwNnoWR60fu7nhljOXMm/+0Kur6ptFZqNRy/n0YhOzQ5G4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RQ1BOYoO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9Y08Uixr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E34A606A686;
	Mon,  7 Dec 2026 10:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E34A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RQ1BOYoO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9Y08Uixr
Date: Mon, 07 Dec 2026 10:42:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640138;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SYqAv0aYYtxVwYrTZuckHC/LBbsbPywWQbQBPwrSjuM=;
	b=RQ1BOYoOw907rBmsdM8eihDpJglHxGktvFMyv0oV6vGp4F42W4gasW0ddUzSjLmrwvv+vm
	Xd50I/FVy86dqIX6SCtFfc/8iXvrimu4vqekDxoXfrrxXj8EJWe+TwU8WmWSMEzZqLvCa3
	jMzpoGsdOvYnyPG6T7oDXfxepQUaS3+KuKu9c30wKgtJFIAhuwtTxOU6eudKWUuLPCV0HA
	EnhrCdZ3+ujezceL8RpmVducv912u7nqLFtK5pmzVEz9ykKdwaxWYUIAV2qqI0CqrSlG+4
	3K5t7Fn0bCvQzp9C0wf/8b9hHdBwuMwt64ff1WoPIKyKRhEPqCpfsHkZ2z3sDw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640138;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SYqAv0aYYtxVwYrTZuckHC/LBbsbPywWQbQBPwrSjuM=;
	b=9Y08UixrtRtPRyP1GXINqC/rPErXMN+xnq75u75WmnOoig/RPRbPpI7ShwjM9oeoMV2q9H
	V3A2LTBXaeapLHDw==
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
Message-ID: <179664013709.2286038.10834067945362198922.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     31a37c792da540256abfda4a0a298ebbe13c57eb
Gitweb:        https://git.kernel.org/tip/31a37c792da540256abfda4a0a298ebbe13=
c57eb
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:06:59 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:31:29 +01:00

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

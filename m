Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835410;
	b=Oz9Kaze9tm0KcSPKlp3GnbUmj8NdqZg6tLoI/8lJUNnyjOiR1amFWbgxtlSwnH+dviiC
	 QHf0Q6EtI3TbkvJ8rbJN6MxZbcatCbbEV3OSqj5FnpfHW+bAFPPwrmCGQs+cup2zWv25z
	 xmdMlpluj6FU5ig/qQZeK5QCkK2okux3a0R+Vc6hT8K8u7O2RwlXxbxD13XgtqyVTWPIR
	 QnWGLGqpXDNlnYNZC5/v2rW7ilwfV9iMwaZ6f6tg0jT9d2naVfOzEGXyBBmIqtQJMNnBP
	 2fmZwNKxU/puM5TnyXYsAup0Z+QmX/kX4rhhjQQO6H5xvI2HHAOKojBjoU7wIlD0huw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835410;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z78Zipan/eJKjNd7H3QInV7pDqnQF42NwTiGo/O3ojc=;
	b=gQsy3fE/dVFm+JxaBnVSKX3aIg1rPun2/Fe2Jh0jY71x8XpM1JPtiW4LHZhXkfSm/pO8
	 YcuxRfCFfAA5gPtDZGNfBSmt19pp/Jl8+UIUEHT33Iq2mfMvfotK0RY7/dlrEPkysL6R4
	 nh+T6sg+FbZvADWsXOFNqJFihEwZ0WseUvIUE64mYQCDNlUUBKlfSbTbCJZ/RpskJEyiM
	 44M+tULXOUWx3p6UVSK8pfbHNA0Mjy91DuuHwcOuXPG3sUqRowesuBSi5c47R3slCINaF
	 T+xA1RWEMfe3fmn6DxqfKla9Pjg0eo2no1FganmSn0jaS/CVIjWxPiGoy1bUCBvxSYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="pFUjCDq/";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777DC606A33A;
	Wed,  9 Dec 2026 16:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777DC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pFUjCDq/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796835402;
	bh=Z78Zipan/eJKjNd7H3QInV7pDqnQF42NwTiGo/O3ojc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pFUjCDq/rHSTK4KgYapUCyQjh1Ltht9D9CLgKrRd7Kkb44xpFmrcQMhayb/YuZfGy
	 cmW1bUeuwUqAQ+65HLVn7Qipwl9537cn+Y5dGY0EalOdVeG/l/oUOFdLet0BaK+cs7
	 ed/ISxNRa/fJNIigY/fmaZhe6creWKsnioZbA0loCtPfP4IadRhonLBPEgHFGHsDG7
	 UOkBZIi3+sS7kZTr18Si26nZiTrJrW/xGW8H9L76/E14j9cdi+AjG3WJB/NNKfWogh
	 NFcA3kBd0slQgztElJV22KyTypwmaELAFT9EHRUsrUuK5fkBjiy62u5iV6hW962K2g
	 SolhbDobTlnig==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jl26y1mytzcmc;
	Wed, 09 Dec 2026 11:56:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	shuah@kernel.org,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/8] locking/rtmutex: Do not stop the chain walk at an owner whose top waiter changed
Date: Wed,  9 Dec 2026 11:56:33 -0500
Message-ID: <20261209165638.570115-5-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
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

rt_mutex_adjust_prio_chain() stops the walk at an owner when the top
waiter of the lock just walked is not the top pi waiter of that owner.
It assumes that this lock does not set the owner's priority, so there
is nothing to pass on. But the step at that lock can lower the owner's
top pi waiter below a waiter on another lock. The owner's priority
then drops, and the walk does not pass it on.

For example, O and M are SCHED_OTHER tasks. W is a SCHED_FIFO 50 task,
and Z a SCHED_FIFO 20 one. At the start:
- O holds L2.
- M holds L1 and L1', and waits on L2.
- W waits on L1', and Z waits on L1. M and O run at 50.

Then another task switches W to SCHED_OTHER. The walk from W gives M
the priority of Z, 20, and stops at M. O keeps running at 50 until it
releases L2. It runs ahead of real-time tasks of priority 21 to 49
meanwhile.

Fix this by removing that check. The next check still stops the walk
when the waiter of the owner on the next lock already has the owner's
priority. Then there is nothing to pass on.

With deadlock detection on, the check only stopped the requeueing for
the rest of the walk. The walk now requeues there too.

The case top_waiter_moves of futex_lock_pi_inherit fails without this
patch and passes with it, with and without PREEMPT_RT.

The Sashiko AI review of a series on SCHED_DEADLINE found this bug.

Fixes: 23f78d4a03c5 ("[PATCH] pi-futex: rt mutex core")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 11dfa67352d5..1e87d177b502 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -806,23 +806,13 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	 * Drop out, when the task has no waiters. Note,
 	 * top_waiter can be NULL, when we are in the deboosting
 	 * mode!
+	 *
+	 * Go on when top_waiter is not the top pi waiter of @task. The
+	 * requeue [11] at the previous lock can have lowered the priority of
+	 * @task.
 	 */
-	if (top_waiter) {
-		if (!task_has_pi_waiters(task))
-			goto out_unlock_pi;
-		/*
-		 * If deadlock detection is off, we stop here if we
-		 * are not the top pi waiter of the task. If deadlock
-		 * detection is enabled we continue, but stop the
-		 * requeueing in the chain walk.
-		 */
-		if (top_waiter != task_top_pi_waiter(task)) {
-			if (!detect_deadlock)
-				goto out_unlock_pi;
-			else
-				requeue = false;
-		}
-	}
+	if (top_waiter && !task_has_pi_waiters(task))
+		goto out_unlock_pi;
 
 	/*
 	 * If the waiter priority is the same as the task priority
-- 
2.47.3


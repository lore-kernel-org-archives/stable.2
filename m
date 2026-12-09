Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835410;
	b=dC5zfxU/79eYS/Q0CfDq7iS/r8r5z8hHgqjWafYoyN+n4qMKG37x6oLHnO+NUOj9vy97
	 Lp5ZhcUJj8ZhwM7ish8naiQ1GvOE0q+AbfSAUJg5CKZIfn5dvt0OvdMOF2mGIix3D/nrg
	 q76n/B4t2UyX6IpblgHSebwe5LWHnpQDGN7MtW2d2Fxe3YPN5YAiUeYSW/I82FxU+EJef
	 amgRZtVN5nIoj20sHfbKpZtwd4N727gbYXYVRQm6Wi05Mt61qKrgtcYSjieb842g9o22X
	 sBdgQytw+T3dtxA88gr4u6A6xU8SCJEbBmKBDLGYVd3SHl0iHRut+WCiu9sUjaqabVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835410;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yGsuRs3XGEeS9Dr2pJoA4xdbB5IC9NHbW60bbt7wclc=;
	b=rjDtOXQUsh1CV26QpPpOvJl4YhTTZCRoaryS2AH+vgN0wCacxBebhzVMrmMokD0yIl20
	 7iMdUvNC6IYVwPqxDpik5OHKO80ngG0ohserZesBldcqtKkaKLtv0Ex2GDcvGvN8qlfjB
	 cmdmpAprH4t47/VhDm7i0jfM6BMal4M7QubiWw+Zsz4+mmBEGyBaLz3aB0EHXn7WqcDm5
	 poRRilhhd/c0yYc3qNiyVdvNDyu5LIJRC8AhYUn8r4aJazRZ5lbuUEk9L2v5KNp56KbCg
	 LdTirP1KvG+ga1nFpuKRPwzq5Mm7p58Ewm9U4uqnWtaJt+zote/LooM7+jtbLp7f//g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kCnCdghv;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777B1606A339;
	Wed,  9 Dec 2026 16:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777B1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kCnCdghv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796835401;
	bh=yGsuRs3XGEeS9Dr2pJoA4xdbB5IC9NHbW60bbt7wclc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kCnCdghvwf28LGOMaV2/Z+WP5AaZ1WHSU3jA7c37i8wzZ0PEKRAljSyl+oV31Fy40
	 e/Ki8Gyd3i37toS4b/JIC6TalHEpkmcRRZdIcQc+Y82m6+3Jkr3vqS5muzyq0bOts8
	 0itSp5p8BCILCLh7Px1MHWMGXcADAQrxxYFO4d5UL/xMzbnp8oy8orpXY4SQ2DgRTU
	 3SAX0A9Xl3DGqW9YCkIFTQMoXKEPCzazI1OorejXHDHBOzuqdVxh85930i2npZ5UXp
	 OkAOiTNLSVuHtb/57RqR5vsLq2lhvxTxohAmmGR2zN0iuXIYD0y8l8A+L2ueXQfuo7
	 NABycprThmvSg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jl26x5ntvzcqF;
	Wed, 09 Dec 2026 11:56:41 -0500 (EST)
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
Subject: [PATCH v3 1/8] locking/rtmutex: Stop spinning on the owner when the waiter is woken
Date: Wed,  9 Dec 2026 11:56:30 -0500
Message-ID: <20261209165638.570115-2-mathieu.desnoyers@efficios.com>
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

rtmutex_spin_on_owner() does not abort spinning if the task state
returns to TASK_RUNNING. This can happen if the task receives a signal
or timeout. It will continue to spin on the lock as long as the owner is
on the CPU and so delaying the processing of the signal or timeout
condition.

This affects PI futex users in general and ww_mutexes users on
PREEMPT_RT.

Stop spinning when the task state changes to TASK_RUNNING. Return true
to let the caller check condition again instead going to the scheduler.
Skip this in rtlock_slowlock_locked() which can not be interrupted and
always needs to acquire the lock.

Fixes: 992caf7f1724 ("locking/rtmutex: Add adaptive spinwait mechanism")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..0ea27f442d03 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -1494,7 +1494,8 @@ static __always_inline void __rt_mutex_unlock(struct rt_mutex_base *lock)
 #ifdef CONFIG_SMP
 static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 				  struct rt_mutex_waiter *waiter,
-				  struct task_struct *owner)
+				  struct task_struct *owner,
+				  bool check_wakeup)
 {
 	bool res = true;
 
@@ -1510,6 +1511,11 @@ static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 		 * the rcu_read_lock() ensures the memory stays valid.
 		 */
 		barrier();
+		/* If became running, trylock again or abort (signal/
+		 * timeout)
+		 */
+		if (check_wakeup && task_is_running(current))
+			break;
 		/*
 		 * Stop spinning when:
 		 *  - the lock owner has been scheduled out
@@ -1531,7 +1537,8 @@ static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 #else
 static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 				  struct rt_mutex_waiter *waiter,
-				  struct task_struct *owner)
+				  struct task_struct *owner,
+				  bool check_wakeup)
 {
 	return false;
 }
@@ -1665,7 +1672,7 @@ static int __sched rt_mutex_slowlock_block(struct rt_mutex_base *lock,
 			owner = NULL;
 		raw_spin_unlock_irq_wake(&lock->wait_lock, wake_q);
 
-		if (!owner || !rtmutex_spin_on_owner(lock, waiter, owner)) {
+		if (!owner || !rtmutex_spin_on_owner(lock, waiter, owner, true)) {
 			lockevent_inc(rtmutex_slow_sleep);
 			rt_mutex_schedule();
 		}
@@ -1890,7 +1897,7 @@ static void __sched rtlock_slowlock_locked(struct rt_mutex_base *lock,
 			owner = NULL;
 		raw_spin_unlock_irq_wake(&lock->wait_lock, wake_q);
 
-		if (!owner || !rtmutex_spin_on_owner(lock, &waiter, owner)) {
+		if (!owner || !rtmutex_spin_on_owner(lock, &waiter, owner, false)) {
 			lockevent_inc(rtlock_slow_sleep);
 			schedule_rtlock();
 		}
-- 
2.47.3


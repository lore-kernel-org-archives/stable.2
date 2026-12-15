Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354545;
	b=GonCJrUmQ6q9I6ZKBJCQcqFIImzDqe5kc7FgnNR5qhV87Y86c1GL/RsF+IUXvybP3dY1
	 fRyqcBVnvve+KFIJtF4GhYqHkiKm6XAGeycWh6mKKlIU5SNdk19f5V4dsm107/DVdZuSk
	 XpIlsyhWgYWMVAED7jFiHLt0WcEAzknMQFe2oY8MF+CEZ2zBIgMoqETANjSi0CZsCZbkf
	 Nw+J+1issRqvxeNbT6rka8co8pmbRKtmZ4W8CrXzkvt/GWUCc1UR2wqSVAsCiL5fRXfTz
	 GEFeNXAX6Rzo7RIwQhd0OXkJ1Oi1rdOx9fVFC/HRGYhFqAnbtIFrI8cfER0wdFPe6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354545;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TSaHxRamzXeeIffDn7Dsnn8od03A4waHswqJ08wL488=;
	b=u15i90/WeGvQZHa5ES/uxGuDmhc9vLCp1fWFjxsLwd7MSx1TXHVTBVIsuI8wTTcCr/gI
	 KpxHoyRmie/OYb2N5UDI8V9YOgCvjTxxttBT8YY5LX9E+9zB8XKnJR4hQA2yOgc7YDtn0
	 egCPKStOQrvzjjf30EtavEqZ5A1o9v+r8h3t+NNCbTQsFH7bC0xwGUGjTyy+n74XsMqad
	 zKi7N5RC8WmZtbVOhbKivfj+1l07Qe0t9oNW0a4qZ5FtG0fCoczayE3h/LD6z6a2p4EAL
	 jbGN8VLY7Nx0qQZ5+mNZzTOZUvomQLvHG1Lb9Af2mifSj+x8GeJC3uQECHplvJwkq+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cbk1bgDR;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74529606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74529606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cbk1bgDR
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1EvpJoKTE+qwcHO8mMhJ2ahtMDqZ7DT3XDb+xr/E6To=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797354542; v=1; x=1797959342;
 b=Cbk1bgDRnfVXwiSD5RYGZkSisNgiE32pcCJmnVKUlr4kmD0D3/rJnD7RAzDGL8aLIM5U6O5p
 pDWM5tNft1s2228Toi80xh8y8Tdmx9s9OU/ZqYXSZiyAvVwN1JkeWFO9msjTxb3AZYeGLPzVC+x
 TlnxAln+ZHf3uBaFMqxBezqY=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a5c6bd51ee24e0a;
	Tue, 15 Dec 2026 17:09:02 +0000
X-Mizu-Trace-ID: 3a5c6bd51ee24e0a
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: gregkh@linuxfoundation.org
Cc: hang.zhengyang1010@gmail.com,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 6.12.y] sched_ext: Don't enable or disable a task being forked on class changes
Date: Wed, 16 Dec 2026 01:08:42 +0800
Message-ID: <20261215170841.27590-2-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121524-synthesis-pacifier-d073@gregkh>
References: <2026121524-synthesis-pacifier-d073@gregkh>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

commit 8c8dc4ec717f2ec7cb883b691f67c715e7d2b02a upstream.

A new task is visible by PID before scx_post_fork() runs and stays in
SCX_TASK_INIT until then. If another task moves it to or off the ext
class with sched_setscheduler() in that window, switching_to_scx()
enables it or switched_from_scx() disables it, and scx_post_fork() then
makes its own transition. ops.enable() runs twice, or ops.disable() runs
for a task that was never enabled, and the state check warns:

  [    8.241338] sched_ext: Invalid task state transition 0x4000000 -> 0x8000000 for scxfk[266]

Leave such a task to scx_post_fork() in both callbacks, and make
scx_post_fork() set READY and check the class under the rq lock that
the callbacks hold.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ chengyang: 6.12 has no sub-scheduler re-homing, and its root enable
  inits tasks before any can switch to ext; reword the comment for that ]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 kernel/sched/ext.c | 42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 89c990915087..b66fcdb387b9 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -3898,21 +3898,23 @@ int scx_fork(struct task_struct *p)
 void scx_post_fork(struct task_struct *p)
 {
 	if (scx_ops_init_task_enabled) {
-		scx_set_task_state(p, SCX_TASK_READY);
+		struct rq_flags rf;
+		struct rq *rq;
 
 		/*
-		 * Enable the task immediately if it's running on sched_ext.
-		 * Otherwise, it'll be enabled in switching_to_scx() if and
-		 * when it's ever configured to run with a SCHED_EXT policy.
+		 * Enable @p now if it is on the ext class. Otherwise,
+		 * switching_to_scx() enables it if it ever switches over.
+		 *
+		 * A class switch before this point leaves enabling @p to us.
+		 * Set %READY and test the class under the rq lock it holds, so
+		 * that it can't run between the two and enable @p twice or not
+		 * at all.
 		 */
-		if (p->sched_class == &ext_sched_class) {
-			struct rq_flags rf;
-			struct rq *rq;
-
-			rq = task_rq_lock(p, &rf);
+		rq = task_rq_lock(p, &rf);
+		scx_set_task_state(p, SCX_TASK_READY);
+		if (p->sched_class == &ext_sched_class)
 			scx_ops_enable_task(p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	spin_lock_irq(&scx_tasks_lock);
@@ -3975,7 +3977,14 @@ static void prio_changed_scx(struct rq *rq, struct task_struct *p, int oldprio)
 
 static void switching_to_scx(struct rq *rq, struct task_struct *p)
 {
-	scx_ops_enable_task(p);
+	/*
+	 * A task being forked is %INIT until scx_post_fork(), which enables it
+	 * if it is on the ext class by then. Enabling it here as well would
+	 * call ops.enable() twice. Root enable inits all other tasks before any
+	 * task can switch to the ext class, so no other task can be %INIT here.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_ops_enable_task(p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -3988,6 +3997,15 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
 {
+	/*
+	 * %INIT means @p is being forked and hasn't been enabled.
+	 * scx_ops_disable_task() would WARN and call ops.disable() without a
+	 * matching ops.enable(). scx_post_fork() will find @p off the ext class
+	 * and leave it %READY.
+	 */
+	if (scx_get_task_state(p) == SCX_TASK_INIT)
+		return;
+
 	scx_ops_disable_task(p);
 }
 
-- 
2.56.0


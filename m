Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354479;
	b=UK3QEOv9YoL7nAtfZHmdd6me5TTrNceM3TZyZzmpDGXA+WMqE8zOIZjYLXPQbXcropSq
	 585jV1WPZxq/flATfXKb9RQCaVJwyEIUTScMnEL2AcBWNCrmRhVWN2s0MIdsMc+pl+Kbg
	 rzcJT7qr/13r9qIpkRm3WOf/JFMEMoY5v+Yq/9x/p9JhY53sRk1mw90b8F+AYGX6nmJ5v
	 tnOT0x2IhuOwbihpYcccpdPG1FxU78rYF0i77SdV++OKOn80zCRmqsfRINIHQpX0m36hT
	 NtRuBJ4Eh64bqPCnEGnEo2OMY4buj1cUn0RZ829fhbhXY0R/rsRygqejdy+egXc3a9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354479;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=87VtnnzVDRzK3tG02vh1B7M10u3bv5IRvJ2tcUHQqG8=;
	b=HmKD948+C3Yq0SkuXKyhntpfdDYLAh63fepTDKQ1iKKWyT5w1ke7tc4Tv7s78SqCT0P6
	 vyK4sW2uTVTs75mhkzsqPngfGZk2fAkhgkBdBf6WCPLYnPNyXrCFuFzsga9VQSnZbtS0j
	 zPa6ROo0VZz1juO/dJKsNxEo2x0UyVZnrhNIP0M4aLU7fxIf6Sobjp2gYIkYAivjrsU8J
	 8/PaxzvuZjfbgx4PV1GhN/0wQ4ealy9LM4k7Yf6pp9LEvAGvR69DzeY0ofdIxmZnxbSn+
	 nbgAMdFI2L9eIlWdAUy9VYl2FU8NxXjREHIoP63eJ1fDgSAxo5IOtHMvGDBpF3DenyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kk+pG+XL;
	arc=none smtp.remote-ip=95.215.58.51
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60867606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60867606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kk+pG+XL
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/UIgLAooHYDObk56jkM6wanJApwq+inlveFcc7iLgNs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797354476; v=1; x=1797959276;
 b=kk+pG+XL4eod7r8fds997tMIu76Dy0A/kTltBXaY93r1n9aMMlaZZRigl4WnD0AMNcGd+bkl
 df/7b/hni6UuvtaGE6OJDS10Vk39yeLCcyZ5ZuV8BwtBwvCAthuevhvc5sFROGZsxSh1MjSslq5
 R6FQXTLZZVViDGma1R9Cpfwg=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6e0896d925ffc7b;
	Tue, 15 Dec 2026 17:07:56 +0000
X-Mizu-Trace-ID: f6e0896d925ffc7b
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: gregkh@linuxfoundation.org
Cc: hang.zhengyang1010@gmail.com,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 6.18.y] sched_ext: Don't enable or disable a task being forked on class changes
Date: Wed, 16 Dec 2026 01:07:37 +0800
Message-ID: <20261215170747.27538-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121524-spoiler-amplifier-c2a3@gregkh>
References: <2026121524-spoiler-amplifier-c2a3@gregkh>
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
[ chengyang: 6.18 has no sub-scheduler re-homing, and its root enable
  inits tasks before any can switch to ext; reword the comment for that ]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 kernel/sched/ext.c | 42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index f430f77454d4..ec357c79f4eb 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -3088,21 +3088,23 @@ int scx_fork(struct task_struct *p)
 void scx_post_fork(struct task_struct *p)
 {
 	if (scx_init_task_enabled) {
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
 			scx_enable_task(p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	raw_spin_lock_irq(&scx_tasks_lock);
@@ -3181,7 +3183,14 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 {
 	struct scx_sched *sch = scx_root;
 
-	scx_enable_task(p);
+	/*
+	 * A task being forked is %INIT until scx_post_fork(), which enables it
+	 * if it is on the ext class by then. Enabling it here as well would
+	 * call ops.enable() twice. Root enable inits all other tasks before any
+	 * task can switch to the ext class, so no other task can be %INIT here.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_enable_task(p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -3194,6 +3203,15 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
 {
+	/*
+	 * %INIT means @p is being forked and hasn't been enabled.
+	 * scx_disable_task() would WARN and call ops.disable() without a
+	 * matching ops.enable(). scx_post_fork() will find @p off the ext class
+	 * and leave it %READY.
+	 */
+	if (scx_get_task_state(p) == SCX_TASK_INIT)
+		return;
+
 	scx_disable_task(p);
 }
 
-- 
2.56.0


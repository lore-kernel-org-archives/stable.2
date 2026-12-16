Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435942;
	b=uqwXcj+yKmimbA/jj/j46yJE4RfRJjcDGDF/Y9j4IxlSiL7ZTX/n7d0DJqb1ZTOFScxq
	 iZie/kf5YilkUD0QudUafnS3cmoo9u3YzqU6M3lIZdW2OW6JExdo7iGvzHmQqL/PVXPtn
	 MqnzVC6QprFOTpYsFaq4E7RWeO8xkuvLo+quICdqZUHYvmTaGefmnZxHBaAksnkzK5+Vt
	 Jda/1bpzEzO+W7tAddHWpp6TgZOURKz6TgnrV+rTGvV+1Z5E1PXqBPCNZm91F/gU5XELn
	 HgmhyJrnJZE0RYKS3mDmpBwde7aGrL8BbeUtMK/r6mKuuYR7fpS95c7H8v61COLUGxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435942;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cRA/M16YEylDz2FdB2MylIeCrhQZB2SZROY3844316c=;
	b=tKfLjQuJxmhU9SX10euc4l9Wy1h7FRleKoGAjNSHMlzFoHVWmTbCC9VaJuEIBn2+WOch
	 Eg1wnqGEoC51DmZYDwlTeqr50adyzwWKNvNyFC23Qy+gHJmg1cxteR5ygaXNXUlfvzWwa
	 nAdtImwDYtR3AMRLK4vbHxn5UtedkOz5dGqg5pdErgFWILVjuxfykd1G4bKRz9gdXSIDL
	 LK0N3r1YNE4ePubtaoYmxr0NUlfxJ4Qu0n8hoKq/ALbS187V+PmbfkboXjHSnE+K0FNB6
	 fVyHT7PS5I0oFa5gW0E6FCMK6d8zAWE6CPtS8BGRH+Z0LgRtF6C49FGAMRksGibdsaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJvmJD0z;
	arc=none smtp.remote-ip=95.215.58.248
Received: from mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E22A606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E22A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJvmJD0z
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=z6eInDikCoE+YVHsIUsObsm45cJaG4vCPPespaZKUVQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797435939; v=1; x=1798040739;
 b=iJvmJD0zuR7fgKpGtf57xcYrj6yekOdmx3S8IXiT9+Vld3muL+jN9Ya2n4Fh/79y4cSCCplG
 JD9LWVAjTjVhHV4TjMg4zz5Lza2V/FkeYaT0266pqQ67NWUzY0iI6jQSHbAMICfvtk/jsX5OWX/
 Fp13HJWN04abgqmDyN+hJr7Y=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 374bfa03b43a2368;
	Wed, 16 Dec 2026 15:45:39 +0000
X-Mizu-Trace-ID: 374bfa03b43a2368
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: gregkh@linuxfoundation.org
Cc: hang.zhengyang1010@gmail.com,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 7.3.y] sched_ext: Don't enable a task twice when it migrates during fork
Date: Wed, 16 Dec 2026 23:45:14 +0800
Message-ID: <20261216154525.20828-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121519-unabashed-victory-1d77@gregkh>
References: <2026121519-unabashed-victory-1d77@gregkh>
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

commit c65f28c86c4b80643df67e5835c2f6fc3e9dbefa upstream.

A cgroup.procs write can migrate a new task between cgroup_post_fork()
and scx_post_fork(), while it is still in SCX_TASK_INIT. If the new
cgroup belongs to another scheduler, scx_rehome_task() sets the task
READY there and, on the ext class, enables it. scx_post_fork() then does
the same again, so ops.enable() runs twice, or the state check warns
about READY -> READY.

Leave such a task at INIT in scx_rehome_task() and let scx_post_fork()
finish it under the rq lock, as the previous patch made it do.

Fixes: bf9dee58ab56 ("sched_ext: Re-home tasks on cgroup migration")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ chengyang: context only, 7.3's scx_rehome_task() takes the
  sched_change guard without scx_prepare_task_sched_change() ]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---

Built on v7.3.9 plus Sasha's three 7.3.y sched_ext backports from
2026-12-15 with CONFIG_SCHED_CLASS_EXT=y.

 kernel/sched/ext/ext.c |  8 ++++----
 kernel/sched/ext/sub.c | 27 ++++++++++++++++++++-------
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 14436b2d8e37..eab78e5fbe75 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4422,10 +4422,10 @@ void scx_post_fork(struct task_struct *p)
 		 * Enable @p now if it is on the ext class. Otherwise,
 		 * switching_to_scx() enables it if it ever switches over.
 		 *
-		 * A class switch before this point leaves enabling @p to us.
-		 * Set %READY and test the class under the rq lock it holds, so
-		 * that it can't run between the two and enable @p twice or not
-		 * at all.
+		 * Only we move @p from %INIT to %READY. Until then, a class
+		 * switch or a re-home leaves enabling @p to us. Set %READY and
+		 * test the class under the rq lock they hold, so that neither
+		 * can run between the two and enable @p twice or not at all.
 		 */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index c06017429890..9613f81bca69 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1467,24 +1467,37 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to, normally overriding
+ * the state to %SCX_TASK_READY to account for the already completed init. A
+ * task on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root,
+ * stays %READY and is enabled by switching_to_scx() if it switches over.
+ *
+ * The exception is a task still being forked, which a cgroup migration can
+ * reach between cgroup_post_fork() and scx_post_fork(), at %SCX_TASK_INIT.
+ * scx_post_fork() makes @p %READY on @to and enables it if it is on the ext
+ * class, so leave @p at %INIT. Making @p %READY here too would enable it twice
+ * or trigger a READY -> READY validation failure.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	u32 state;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	/* the exit and re-init below overwrite it, read it first */
+	state = scx_get_task_state(p);
+
 	scoped_guard (sched_change, p, DEQUEUE_SAVE | DEQUEUE_MOVE) {
 		scx_disable_and_exit_task(scx_task_sched(p), p);
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (state != SCX_TASK_INIT) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 
-- 
2.56.0


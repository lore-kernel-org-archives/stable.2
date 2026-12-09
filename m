Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835346;
	b=XYeUpahsYejLY8PVijKHeZWX95pCMd02wbgKTj5VgwpT0E64PzGGXnJzTWp7KDHMbUaR
	 ilTZj785lrGzPZyLIZLkWZeh9pBFIE6yL2Qpn7fT3CkviwuDW2VHy2WPLtNv/1WqjrD+o
	 7BhYOVWddFL4pzJbdSpRC1Wp8B0SVr/G9ov98KfYxuNXUqOErU/ITUnaNYgP1tWp5eUPL
	 f6fIwQWYIFw9wN/0cDHlHXPVVJ9fANSXV2QFJLbt6+xdlDMqXw1r/YkTl34pxVWnBOvi8
	 89UAMLmv5LtDN0TRe9nFFWdiSFqVGVJKLF3rIDZAB/LNE1HC4MXmurFVWAaz4A7NYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835346;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EVxW35l7Sx17sElZ7aeWT9bibid3MTXdYqrtvc/UbCU=;
	b=dF5aYUaI8a4wM0f6uBzu80smClLAwp88+vABQsGwV0Du9LL+S50CKedEbL+yyUBPcsYD
	 +UTZwBkABdAjWatpSDd/8gKk3uBhA07bhUIGZOgrEJblnnq4cOT8o/lriF6zfHl61fiKf
	 wlrbJyTB9vJebv20hQVfx9N/bkY2+ELDcGE6XYCDd6OTTVZ9WaiXT+Y3NemzEum5PsWaM
	 t1GZvItvjTIAb6TkdFBPzqanZrDu/BxJWs5tGzLWomXdCrZ+JS70T7Jv52ibN2ybJ7Me2
	 84AsohYkZR+1rRuJL0/9hyIyZwxXnEfCU3wlgf1cgyRgVvK/FT9uDUFcoZK45YHIziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RNOZzEYl;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98A8606A68E
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98A8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RNOZzEYl
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xeFKpMm1cN0i/HJH2kObUexgUYdX6pRXmICgIlXUGrM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835343; v=1; x=1797440143;
 b=RNOZzEYlIdIjwFz+4dQUGQWnl2IieK6L8u33zy3pODzTCFjXlsDeu6olBPBSUjPa/EkrTNyO
 XAb0VvaBRjH5zWvyy1Yurm7Fc051zBo96QRyGPiD5mizf8fwAD/q59ZMX/KUdZzmdkhl62LGDVQ
 fvz1nTIWkSI5JgiTi7s3oXkY=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3d5e4729f44bde3f;
	Wed, 09 Dec 2026 16:55:43 +0000
X-Mizu-Trace-ID: 3d5e4729f44bde3f
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/8] cgroup: kill a child forked while cgroup.kill runs
Date: Wed,  9 Dec 2026 08:55:18 -0800
Message-ID: <20261209165525.3433580-2-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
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

A process forked while cgroup.kill is walking its parent's cgroup can
survive the kill:

  kill                               fork
  ----                               ----
  kill_seq++
                                     cgroup_can_fork() reads kill_seq
  iterator returns the parent
  and moves on
                                     copy_process() sees no SIGKILL yet
                                     and commits to the fork
  send SIGKILL to the parent
                                     cgroup_post_fork() links the child
                                     behind the iterator; kill_seq is
                                     unchanged, so the child lives

The fork read kill_seq after the kill started, so the check from commit
b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill") misses it.
The window is the gap between the iterator step and send_sig(), and
preemption can stretch it.

Make kill_seq a seqcount and hold it for writing while __cgroup_kill()
walks the tasks. cgroup_post_fork() kills the child if
read_seqcount_retry() fails, that is, if a walk was running when the fork
sampled kill_seq or one started since. A walk that ended before the
sample has already sent SIGKILL to the parent, so the fork fails. A walk
that starts after the child is linked finds the child. CLONE_INTO_CGROUP
forks hold cgroup_mutex across both reads, so the check never fires for
them.

The walk is preemptible and the readers never wait for the count to
become even, so use the raw write helpers.

Reproduced in a VM with a sleep between the iterator and send_sig(): the
child survived in 5 of 5 runs, and in 0 of 5 with this patch.

Fixes: b69bb476dee9 ("cgroup: fix race between fork and cgroup.kill")
Cc: stable@vger.kernel.org # v5.14+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h |  6 +++---
 kernel/cgroup/cgroup.c      | 37 +++++++++++++++++++++++--------------
 2 files changed, 26 insertions(+), 17 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index cbfe8937647c..a3e2b570f8cf 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -528,10 +528,10 @@ struct cgroup {
 	int nr_threaded_children;	/* # of live threaded child cgroups */
 
 	/*
-	 * Sequence number for cgroup.kill. Incremented with both cgroup_mutex
-	 * and css_set_lock held. Readers hold either one.
+	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
+	 * __cgroup_kill().  Writers hold cgroup_mutex.
 	 */
-	unsigned int kill_seq;
+	seqcount_t kill_seq;
 
 	struct kernfs_node *kn;		/* cgroup kernfs entry */
 	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e5f92b92362a..02f4f57b41f7 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2134,6 +2134,7 @@ static void init_cgroup_housekeeping(struct cgroup *cgrp)
 	INIT_LIST_HEAD(&cgrp->cset_links);
 	INIT_LIST_HEAD(&cgrp->pidlists);
 	mutex_init(&cgrp->pidlist_mutex);
+	seqcount_init(&cgrp->kill_seq);
 	cgrp->self.cgroup = cgrp;
 	cgrp->self.flags |= CSS_ONLINE;
 	cgrp->dom_cgrp = cgrp;
@@ -4330,9 +4331,16 @@ static void __cgroup_kill(struct cgroup *cgrp)
 
 	lockdep_assert_held(&cgroup_mutex);
 
-	spin_lock_irq(&css_set_lock);
-	cgrp->kill_seq++;
-	spin_unlock_irq(&css_set_lock);
+	/*
+	 * The walk can signal a forking parent after copy_process() passed its
+	 * fatal_signal_pending() check, and can pass the parent before the
+	 * child is linked.  So hold kill_seq for writing during the walk:
+	 * cgroup_post_fork() kills the child if a walk was running when
+	 * cgroup_css_set_fork() sampled kill_seq, or if one started since.  The
+	 * raw helpers don't require preemption to be off, which this walk
+	 * needs, and the readers never wait for the count to become even.
+	 */
+	raw_write_seqcount_begin(&cgrp->kill_seq);
 
 	css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it);
 	while ((task = css_task_iter_next(&it))) {
@@ -4347,6 +4355,8 @@ static void __cgroup_kill(struct cgroup *cgrp)
 		send_sig(SIGKILL, task, 0);
 	}
 	css_task_iter_end(&it);
+
+	raw_write_seqcount_end(&cgrp->kill_seq);
 }
 
 static void cgroup_kill(struct cgroup *cgrp)
@@ -6970,7 +6980,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 	spin_lock_irq(&css_set_lock);
 	cset = task_css_set(current);
 	get_css_set(cset);
-	kargs->kill_seq = cset->dfl_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&cset->dfl_cgrp->kill_seq);
 	spin_unlock_irq(&css_set_lock);
 
 	if (!(kargs->flags & CLONE_INTO_CGROUP)) {
@@ -7034,7 +7044,7 @@ static int cgroup_css_set_fork(struct kernel_clone_args *kargs)
 
 	put_css_set(cset);
 	kargs->cgrp = dst_cgrp;
-	kargs->kill_seq = dst_cgrp->kill_seq;
+	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
 	return ret;
 
 err:
@@ -7154,7 +7164,7 @@ void cgroup_post_fork(struct task_struct *child,
 		      struct kernel_clone_args *kargs)
 	__releases(&cgroup_threadgroup_rwsem) __releases(&cgroup_mutex)
 {
-	unsigned int cgrp_kill_seq = 0;
+	bool kill_seq_changed = false;
 	unsigned long cgrp_flags = 0;
 	bool kill = false;
 	struct cgroup_subsys *ss;
@@ -7168,13 +7178,12 @@ void cgroup_post_fork(struct task_struct *child,
 
 	/* init tasks are special, only link regular threads */
 	if (likely(child->pid)) {
-		if (kargs->cgrp) {
-			cgrp_flags = kargs->cgrp->flags;
-			cgrp_kill_seq = kargs->cgrp->kill_seq;
-		} else {
-			cgrp_flags = cset->dfl_cgrp->flags;
-			cgrp_kill_seq = cset->dfl_cgrp->kill_seq;
-		}
+		struct cgroup *cgrp = kargs->cgrp ?: cset->dfl_cgrp;
+
+		cgrp_flags = cgrp->flags;
+		/* see __cgroup_kill() */
+		kill_seq_changed = read_seqcount_retry(&cgrp->kill_seq,
+						       kargs->kill_seq);
 
 		WARN_ON_ONCE(!list_empty(&child->cg_list));
 		cset->nr_tasks++;
@@ -7209,7 +7218,7 @@ void cgroup_post_fork(struct task_struct *child,
 		 * child down right after we finished preparing it for
 		 * userspace.
 		 */
-		kill = kargs->kill_seq != cgrp_kill_seq;
+		kill = kill_seq_changed;
 	}
 
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta


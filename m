Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586218;
	b=lT7vdLRJzLfreewBl+msEH7rmFeLDR2J5Mj5Of5/PR7YDSaCEffZ3l0jGubBHfdBMimh
	 KguZu3RP5z/n7Mo94QTKeLdt0yjwlwvY3SNGeIm9cwMLvRwgm62tQCX3Y/Z8TBC5x2NNx
	 2uFEFa40Ey3m5uH0UOd8hq9o/G8qReMgWQu6p9GgicQwl79D6hhy3dqK1bewlCaTF85IT
	 SyWY5Lg0QpsgrgopLiZRLAeyw8b7abjbCQJFf7XT3uWRNZg23UsP1QrVmLSyPX1rvhIbI
	 qrCZzXeorsZN1c9JWPwVYF50XiiX+h1VNONKNoJ/g/KaOebWR/17e1yD36HzHrExhWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586218;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=bqNlFbMJ6rxn+MV9NQZjpwcZ/X+tJ23WBT/ZYjMcb5E=;
	b=GGOw5IndaTsniTLZA2apaZye5i3Ndafz69d/VLiKRiCpbe9nNraO7UfPgrT7tGWKXjkP
	 LJJDpg+5Ne3ZUYxRdhlbZaZHHeLIodrSbBq997u+Cp83Y3g2wmUmTpdQhW1XPOQbXIjbR
	 NWpf5xcDx8HwRSbNof8R/7UMkkXXqrmO7Xgv+xYSyJp6ehyywywEoW0o8AYRaZquvVxL8
	 gJNDOfoa6SC2w896lcGeRNid1iRypEqYBwsZguuVI0OgJdDQxBiBc46ehOBq72euQbaRW
	 P2Yw+5b82D3H5ZOSPGVklUPeejTqZtW/ropJpSe4sE1aAgP562iglDSabde0ej3ulvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/kLBvi9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056F9606A322;
	Sun,  6 Dec 2026 19:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/kLBvi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4C801F0092B;
	Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586217;
	bh=bqNlFbMJ6rxn+MV9NQZjpwcZ/X+tJ23WBT/ZYjMcb5E=;
	h=Date:From:To:Cc:Subject:References;
	b=X/kLBvi9ynjksW5kAjXCekbZH5b/HBJ08mq/GBwVK5XBtnwoGsXMgos7EMCASS23u
	 1b8hQf5j/kueJLbKdOgn9SwuktqueEU6nuOy1HqmnEZC8QwJVAnZQ/lmytYMRWbZzV
	 EJPlZ4HxIw16sY8WHe7MTIWab75pv0ijSkg9GKaketW8V8icAGEutQYwTwxDyynq3I
	 Nvwuvzjqf3rj4jz584SHJ95dgK0+dqYGmuRKA6UYNpcp+oOj3pT08dY6MryRmTl5Fs
	 SS5MK2VEf7ZWZvuQfF8X9tjpKM4LcXjEubjoicR6cEobMuSz1UaCKUpsi0RDde6Sdc
	 3lbMxdgrO8B6g==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xaI93-000000009VC-0qQz;
	Sun, 06 Dec 2026 14:43:37 -0500
Message-ID: <20261206194337.013631135@kernel.org>
User-Agent: quilt/0.69
Date: Sun, 06 Dec 2026 14:43:17 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
Subject: [for-linus][PATCH 4/4] tracing: Fix deadlock and UAF when rmdir races with backup autoremove
References: <20261206194313.417562191@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

__remove_instance() is called with event_mutex and trace_types_lock held
and calls trace_array_cancel_autoremove(), which invokes
cancel_work_sync(&tr->autoremove_work) when work_pending() is true.
However, trace_array_autoremove() calls trace_array_destroy(), which
acquires event_mutex and trace_types_lock.

When a manual rmdir (or trace_array_destroy()) races with a queued
autoremove_work, this creates two bugs:

1. ABBA deadlock: if the worker dequeues autoremove_work between
   work_pending() and cancel_work_sync() and blocks on event_mutex,
   instance_rmdir() blocks forever inside cancel_work_sync() while
   holding event_mutex and trace_types_lock. Lockdep also flags the
   circular dependency:

   WARNING: possible circular locking dependency detected
   repro_rmdir/89 is trying to acquire lock:
   ((work_completion)(&tr->autoremove_work)), at: __flush_work
   but task is already holding lock:
   (trace_types_lock), at: instance_rmdir

   Chain exists of:
     (work_completion)(&tr->autoremove_work)
     --> event_mutex --> trace_types_lock

2. Use-after-free / ABA race: if autoremove_work has already been
   dequeued (so work_pending() returns false) and is waiting on
   event_mutex, trace_array_cancel_autoremove() skips cancellation and
   __remove_instance() frees tr while the work item is still executing
   in the worker. If another trace_array is later allocated at the same
   address before the worker acquires event_mutex, trace_array_destroy()
   could also destroy the wrong instance.

Remove trace_array_cancel_autoremove() and let trace_array_autoremove()
exclusively destroy tr once tr->autoremove_queued is set. Consolidate
trace_array_destroy() and instance_rmdir() so that if tr->autoremove_queued
is set, they release the locks, wait for autoremove_wq to flush, and
return -ENODEV (avoiding double dentry removal in vfs_rmdir()).

Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/179636442838.1289712.13795618409820116708.stgit@mhiramat.c.googlers.com
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.c | 82 +++++++++++++++++++++++++++-----------------
 1 file changed, 51 insertions(+), 31 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 918cc463b23f..bfe405f1fbe9 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -575,11 +575,14 @@ void trace_set_ring_buffer_expanded(struct trace_array *tr)
 	tr->ring_buffer_expanded = true;
 }
 
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
+				 bool from_autoremove);
+
 static void trace_array_autoremove(struct work_struct *work)
 {
 	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
 
-	trace_array_destroy(tr);
+	__trace_array_destroy(tr, NULL, true);
 }
 
 static struct workqueue_struct *autoremove_wq;
@@ -594,16 +597,6 @@ static void trace_array_kick_autoremove(struct trace_array *tr)
 	}
 }
 
-static void trace_array_cancel_autoremove(struct trace_array *tr)
-{
-	/*
-	 * Since this can be called inside trace_array_autoremove(),
-	 * it has to avoid deadlock of the workqueue.
-	 */
-	if (work_pending(&tr->autoremove_work))
-		cancel_work_sync(&tr->autoremove_work);
-}
-
 static void trace_array_init_autoremove(struct trace_array *tr)
 {
 	INIT_WORK(&tr->autoremove_work, trace_array_autoremove);
@@ -8947,7 +8940,6 @@ static int __remove_instance(struct trace_array *tr)
 			set_tracer_flag(tr, 1ULL << i, 0);
 	}
 
-	trace_array_cancel_autoremove(tr);
 	tracing_set_nop(tr);
 	clear_ftrace_function_probes(tr);
 	event_trace_del_tracer(tr);
@@ -8977,39 +8969,67 @@ static int __remove_instance(struct trace_array *tr)
 	return 0;
 }
 
-int trace_array_destroy(struct trace_array *this_tr)
+static int try_remove_instance(struct trace_array *this_tr, const char *name,
+			       bool from_autoremove)
 {
 	struct trace_array *tr;
 
-	if (!this_tr)
-		return -EINVAL;
-
+	/* Making sure trace array exists before destroying it. */
 	guard(mutex)(&event_mutex);
 	guard(mutex)(&trace_types_lock);
 
-
-	/* Making sure trace array exists before destroying it. */
-	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
-		if (tr == this_tr)
-			return __remove_instance(tr);
+	if (name) {
+		tr = trace_array_find(name);
+		if (!tr)
+			return -ENODEV;
+	} else {
+		list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+			if (tr == this_tr)
+				break;
+		}
+		if (list_entry_is_head(tr, &ftrace_trace_arrays, list))
+			return -ENODEV;
 	}
 
-	return -ENODEV;
+	if (!tr->autoremove_queued || from_autoremove)
+		return __remove_instance(tr);
+
+	/* Return positive to flush autoremove work queue */
+	return 1;
 }
-EXPORT_SYMBOL_GPL(trace_array_destroy);
 
-static int instance_rmdir(const char *name)
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
+				 bool from_autoremove)
 {
-	struct trace_array *tr;
+	int ret;
 
-	guard(mutex)(&event_mutex);
-	guard(mutex)(&trace_types_lock);
+	if ((!this_tr && !name) || (this_tr && name))
+		return -EINVAL;
 
-	tr = trace_array_find(name);
-	if (!tr)
-		return -ENODEV;
+	ret = try_remove_instance(this_tr, name, from_autoremove);
+	if (ret <= 0)
+		return ret;
+
+	/*
+	 * Wait outside event_mutex and trace_types_lock for
+	 * trace_array_autoremove() to finish destroying this instance,
+	 * then return -ENODEV so vfs_rmdir() will not run d_delete_notify()
+	 * on the dentry already removed by tracefs_remove().
+	 */
+	flush_workqueue(autoremove_wq);
+
+	return -ENODEV;
+}
 
-	return __remove_instance(tr);
+int trace_array_destroy(struct trace_array *this_tr)
+{
+	return __trace_array_destroy(this_tr, NULL, false);
+}
+EXPORT_SYMBOL_GPL(trace_array_destroy);
+
+static int instance_rmdir(const char *name)
+{
+	return __trace_array_destroy(NULL, name, false);
 }
 
 static __init void create_trace_instances(struct dentry *d_tracer)
-- 
2.53.0

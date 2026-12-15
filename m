Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355609;
	b=zwuXoB1DTsqhM24cwUs6ATHiDaHvCZXC/G01p1va2eab+7nPLyrnNdn9lyjyMPbLbPya
	 cUTq4V0Uo8dBvt5t3jBi4JJsLXu9oYLsgv0GE0FzutmDq6szSqYrGQtvj3YpW4x57Hjmh
	 dZz0H6SOx4A1+yvHONrEg6m3SR+M6yywIuNCSc9pRXLjDmAfOZFNo+AMsfpZJNCoRRBah
	 q5nh2NvHj8R0v/+feOXyIZIKRJcZUKE2h6pl7THefsV/ARd6Lr8WAgAowGzxoloS6yc6K
	 sxW40G/SQ88NuNe7pvnmGCNj/D4D7vV/yLwaywt3thlsXa8O5sRJ0DG30sIqpfrpX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355609;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1RqjNAhMu+czXsnXXJ/Q2eSJSki71UtOKXIdCKtynhU=;
	b=C0JADB50rtI390z9aMWVZr4UuheVz3wRa39wJhAdP3tuLrkdFdG46DazXnxx2EDBPYzY
	 5w1AhW6tAIAmX+nZhD+uDKeFgb7N5duhjNUGXpgAvqDFUv4q2SnXRMT8itZLCNvivP7kA
	 JVjk6ypTYIS8ma8LAVX1Doc+jBsGUOSgKvyKl/NMwBqjQaSJVA/I5ioWHRsOg7K7BmFVq
	 lrdmYLI9NOsUempwusDNSO5m03rgFiDasEbRofuPEQnjg+bF6dCQCung3SCoDoggs1wyM
	 DAl+nTsfZafI1gqZBrEnItYvWA0tBOp2VWF8bK1058akAb5aqvZQd3X0WNzQTgmWHNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g9jRaAOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EBB606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g9jRaAOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BFF1F01564;
	Tue, 15 Dec 2026 17:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355608;
	bh=1RqjNAhMu+czXsnXXJ/Q2eSJSki71UtOKXIdCKtynhU=;
	h=Subject:To:Cc:From:Date;
	b=g9jRaAOMKZlWZxYh/NQDu64yEhb2nSnsEQ7rUGkMCKtL3JrG3OuqsKbE/cKIVO5+M
	 b3VTq9OmsEnyWQhXHJMzM7e96O1jejgZL8xd0jdWAGz23j/og4mtR20VbxUl5OoPa8
	 cYhNNv5JwDWed4+ksKjGhEDF1xcPOFtVId/sv44c=
Subject: FAILED: patch "[PATCH] tracing: Sync and disable fsnotify_work before removing trace" failed to apply to 6.6-stable tree
To: luob87709@gmail.com,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:16:29 +0100
Message-ID: <2026121529-rehydrate-purebred-f9a8@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x a559f93c571944445902b4da4e08ddf7c4f94e3b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121529-rehydrate-purebred-f9a8@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a559f93c571944445902b4da4e08ddf7c4f94e3b Mon Sep 17 00:00:00 2001
From: Bin Luo <luob87709@gmail.com>
Date: Wed, 9 Dec 2026 12:32:33 +0800
Subject: [PATCH] tracing: Sync and disable fsnotify_work before removing trace
 instance

Dynamic tracefs instances create a "tracing_max_latency" file via
trace_create_maxlat_file(), which initializes tr->fsnotify_irqwork and
tr->fsnotify_work. Whenever a snapshot or max latency update triggers
latency_fsnotify(tr), it queues tr->fsnotify_irqwork, whose handler
queues tr->fsnotify_work onto fsnotify_wq to call
fsnotify_inode(tr->d_max_latency->d_inode, FS_MODIFY).

However, __remove_instance() never synchronizes tr->fsnotify_irqwork or
cancels tr->fsnotify_work before calling tracefs_remove(tr->dir) and
kfree(tr). When an instance is removed shortly after a snapshot or
latency update (for example, mkdir + echo 1 > snapshot + rmdir),
kfree(tr) frees an active work_struct and latency_fsnotify_workfn()
subsequently runs on the freed trace_array / removed dentry:

  [    3.687019] ODEBUG: free active (active state 0) object: 00000000d52f4277 object type: work_struct hint: latency_fsnotify_workfn+0x0/0x170
  [    3.994370]  kfree+0x2e0/0x530
  [    4.000631]  __remove_instance+0x6d4/0x960
  [    4.007053]  instance_rmdir+0x94/0xd0
  [    4.014144]  tracefs_syscall_rmdir+0xe4/0x1a0
  ...
  [    4.983120] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
  [    5.055845] Workqueue: tr_max_lat_wq latency_fsnotify_workfn
  [    5.065508] RIP: 0010:latency_fsnotify_workfn+0x66/0x170

Add trace_destroy_maxlat_file() to wait for tr->fsnotify_irqwork via
irq_work_sync() and disable/wait for tr->fsnotify_work via
disable_work_sync() before clearing tr->d_max_latency. Call it after
stopping tracers and event triggers and before tracefs_remove(tr->dir)
in __remove_instance() and in the trace_array_create_dir() error path.
Also guard latency_fsnotify() against a NULL tr->d_max_latency in case
trace_create_file() fails or an early trace_array has not created its
tracefs files yet.

Cc: stable@vger.kernel.org
Fixes: 91edde2e6ae1 ("ftrace: Implement fs notification for tracing_max_latency")
Link: https://patch.msgid.link/20261209043233.384-1-luob87709@gmail.com
Signed-off-by: Bin Luo <luob87709@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index a0b1d38b53e0..f3d603b80a6e 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -8718,6 +8718,7 @@ static int trace_array_create_dir(struct trace_array *tr)
 	ret = __update_tracer(tr);
 	if (ret) {
 		event_trace_del_tracer(tr);
+		trace_destroy_maxlat_file(tr);
 		tracefs_remove(tr->dir);
 		return ret;
 	}
@@ -8953,6 +8954,7 @@ static int __remove_instance(struct trace_array *tr)
 	event_trace_del_tracer(tr);
 	ftrace_clear_pids(tr);
 	ftrace_destroy_function_files(tr);
+	trace_destroy_maxlat_file(tr);
 	tracefs_remove(tr->dir);
 	free_percpu(tr->last_func_repeats);
 	free_trace_buffers(tr);
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 0211db62d6a1..eb82962fda7b 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -895,6 +895,7 @@ static inline bool tracer_uses_snapshot(struct tracer *tracer)
 }
 void trace_create_maxlat_file(struct trace_array *tr,
 			      struct dentry *d_tracer);
+void trace_destroy_maxlat_file(struct trace_array *tr);
 #else
 static inline bool tracer_uses_snapshot(struct tracer *tracer)
 {
@@ -902,6 +903,7 @@ static inline bool tracer_uses_snapshot(struct tracer *tracer)
 }
 static inline void trace_create_maxlat_file(struct trace_array *tr,
 					    struct dentry *d_tracer) { }
+static inline void trace_destroy_maxlat_file(struct trace_array *tr) { }
 #endif
 
 void trace_last_func_repeats(struct trace_array *tr,
diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 72b8e6803144..1d1edebf6f3f 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -382,7 +382,7 @@ late_initcall_sync(latency_fsnotify_init);
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -408,6 +408,17 @@ void trace_create_maxlat_file(struct trace_array *tr,
 					      &tracing_max_lat_fops);
 }
 
+void trace_destroy_maxlat_file(struct trace_array *tr)
+{
+#ifdef LATENCY_FS_NOTIFY
+	if (tr->d_max_latency) {
+		irq_work_sync(&tr->fsnotify_irqwork);
+		disable_work_sync(&tr->fsnotify_work);
+	}
+#endif
+	tr->d_max_latency = NULL;
+}
+
 /*
  * Copy the new maximum trace into the separate maximum-trace
  * structure. (this way the maximum trace is permanently saved,


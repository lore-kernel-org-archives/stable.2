Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929742;
	b=G4HBBfTRzIV2G7Qc/XPQL0H+xdlJVZ8gp1rHMDoPCCFviVogkcxt3HHWEohhi5hdv/0W
	 xeLAFWVeCroehVTzQ6HgI371bIv3D7/gfZZf8k8I5xsMAHC+dbkdrwPK1UL6GwLMjDfml
	 UYqQSEI/EssOsh6BdCskW5pHlX/fD15rrffF46Bhrc0g/pezuCNG2gk8G+KYPZCC8MHvm
	 t4rK7b9NKBUmG7N49tgZOvz1sWm6w1JYKBMP2G8WnI4swtjDqBF3Sw4xeXLj20hOV6FdF
	 Q0BH4wWx5bsveUipNsougDBrDawzaKTkl7ODnooQnclfwITh+ARicc5uRNJGD8rBc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929742;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=J4EraJ8b7G6Cw05OgqaP/D0sO0sgHj3xFKc1Ny1FIWs=;
	b=WjDDMoU669hwndLv4eXgTy41wV/Qx4v9j1sWUplM/Ed7qbypCmZ76Q0r5RVKQfFLEP6N
	 Q9iUnTXOeS2/xUwytcFJhvyNm3O3jEXW5Q8Y81Wfdw3C9qK+eXhl0I+EwTS6EPjCSw5ZD
	 9J4e8RgPwAxCnvQgqdNMtvX6UXk9Ec9wsTSygilelAs72eHdIZNUJjs0fBSHmm/Ge2RSh
	 kYNHbjdKrge5bHt2WgcvNsmRe1cGwNKuhpnatCCf+tREgjPy+JBXE8ItBaNNsiqMHZNAU
	 UuqChxJyZ9R82iQLMyE89B45hJzpfw+hufZTU/bdpPVg0SCINjkApkMHrDpckpkg9Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m17np3yN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46456606A336;
	Thu, 10 Dec 2026 19:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m17np3yN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF851F0092B;
	Thu, 10 Dec 2026 19:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929742;
	bh=J4EraJ8b7G6Cw05OgqaP/D0sO0sgHj3xFKc1Ny1FIWs=;
	h=Date:From:To:Cc:Subject:References;
	b=m17np3yNyLT3d8J4uSv5iRjVqCqE4X9XYHYAgTkKJIMughmuFkv072WmtHNUcW5dy
	 DlsWviMUVuzYdat5thN5OKtxKxilr78LtPx00Us5lFwFGcuNbhCaTI+p8mOnv7zp6h
	 fLuyEUZ1MBbUo2bEp6sT7cegDMt6MuyTw7CNY20sqGQZYpR5fkDZ/mUNCS9cYyOjQy
	 Gq2UdT9CQQMdE2ebZk9bi0zmhYNUiBosGMTOmcnP1lSLk/PEYR4ZTa7RrCzOExoL2O
	 BSXqzNiXlUGWoDfpjSSkyc9z3maciPR6yhpI0IeNb67XCGRrvy83aZk/a4cPJXDfYa
	 EjvLLmmNs/ImA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbjVl-00000004BEK-1zwQ;
	Thu, 10 Dec 2026 14:09:01 -0500
Message-ID: <20261210190901.299421831@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 14:08:15 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 Bin Luo <luob87709@gmail.com>
Subject: [for-linus][PATCH 4/6] tracing: Sync and disable fsnotify_work before removing trace
 instance
References: <20261210190811.689824017@kernel.org>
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

From: Bin Luo <luob87709@gmail.com>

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
---
 kernel/trace/trace.c          |  2 ++
 kernel/trace/trace.h          |  2 ++
 kernel/trace/trace_snapshot.c | 13 ++++++++++++-
 3 files changed, 16 insertions(+), 1 deletion(-)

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
-- 
2.53.0

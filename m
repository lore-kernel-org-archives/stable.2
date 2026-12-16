Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423801;
	b=CXMYAW5LAOM7xsfkifsgMa/iwyoDZPPPsu3n6WwNhLR8b1JFthqEM2NlzIBc2Jgbhv3N
	 SCjBqPKF170bQM2Gg6qJVuO0ow/GKFBVT15ydKCDdVO1MkTm6OczauZUEI7W4RHDNVXez
	 g/2vxP29HJeODKnjj5+Qfl+yjAT0pOg9jZSk2mqOylr7pXkmwjTYtm4bcDMrgDWoLcZMs
	 t0sgFfvQAs7BzovCAqGDvP94+9kiXXL/46EfKwT9PdLdATCHWqfVJ3A5YbQX0Op3ZOgnR
	 r2vlRgyNtf519FFl4IqXHDbyyTDjqjHnWFxdtYaNpDcgUYhojMMAVUyeUlm1DT6c8Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XAaHiqcrA5aHwHlm+ihJqPGIjePLjMksbLlCb9M25Ew=;
	b=roLUSBMFMQTdyty+vpoQQcyZ/v20FE2mzTIf//OQufIQP+bjd4i9RswBI/QjYvLqgLtV
	 QICNgYuE4c6nwxF9mRUKzE92k2Ddm07UL5PubCB0HpffPhBT7N9g7uVXRKwPI2WJmLPkB
	 71UTEswAOUNAmyDeoT+5fZCdVcUoj7W3kplKhMemJ86FKg2DTIsvstRcyv8INwRLmg4Dy
	 12GzKn5VQ7deSsHp3xBDV4EypmFMbwSxkhpafSrElGl7Py+dxwhwsdfN7tv9YtVjp62sM
	 BeBpRjPNU8/0VBIcZjTVzN3iRAlN0+LIWcrvvE+5IMYUxnz4mZ0safmRyXhH3S8056Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opctQC7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37930606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opctQC7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9334C1F00936;
	Wed, 16 Dec 2026 12:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423801;
	bh=XAaHiqcrA5aHwHlm+ihJqPGIjePLjMksbLlCb9M25Ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=opctQC7baugcdJNeQiTo96uDNwavysxTK/Uj0lBetGGj8442chKM2N7mmlfveyHJi
	 JXZx2GfZwZOvFRo20K6uHn7u9B4HE0NV4YjfkjYTxSSrhv1oKfUNlLhBKlUrgOfISU
	 jCL/XoxfHBb93Yuj/CiUZsxkC6ycXZEKh/RgIrEJbRuUfCw3TiDvsRfWJ82NJoOPa4
	 J1+QGAtmmj5I+kzp9dXK4jEY8LFqCXut9EFGbmU8r6pAPXPX/4UZjMLtfWg2JGS2qx
	 vCyqqPLXEoEpsWtIDzAVdAOQkSCRrGYjEd6q8LB3+GzsaDmWbOMCt0BplvJ4wEueZr
	 TagAohYXk6zKA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bin Luo <luob87709@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] tracing: Sync and disable fsnotify_work before removing trace instance
Date: Wed, 16 Dec 2026 07:23:19 -0500
Message-ID: <20261216122238.2829563-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121529-john-album-4896@gregkh>
References: <2026121529-john-album-4896@gregkh>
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

From: Bin Luo <luob87709@gmail.com>

[ Upstream commit a559f93c571944445902b4da4e08ddf7c4f94e3b ]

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
[ sashal: Inlined trace_destroy_maxlat_file() only in __remove_instance() under CONFIG_TRACER_MAX_TRACE. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index a5694efd19005..d205acfcacbdf 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1863,7 +1863,7 @@ late_initcall_sync(latency_fsnotify_init);
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -9696,6 +9696,17 @@ static int __remove_instance(struct trace_array *tr)
 	event_trace_del_tracer(tr);
 	ftrace_clear_pids(tr);
 	ftrace_destroy_function_files(tr);
+
+#ifdef CONFIG_TRACER_MAX_TRACE
+#ifdef LATENCY_FS_NOTIFY
+	if (tr->d_max_latency) {
+		irq_work_sync(&tr->fsnotify_irqwork);
+		disable_work_sync(&tr->fsnotify_work);
+	}
+#endif
+	tr->d_max_latency = NULL;
+#endif
+
 	tracefs_remove(tr->dir);
 	free_percpu(tr->last_func_repeats);
 	free_trace_buffers(tr);
-- 
2.53.0


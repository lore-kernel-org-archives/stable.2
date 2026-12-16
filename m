Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424364;
	b=r2pA57MAREN9Ay6JoCK8RGmj2aqUKRRxSCAd09QJvdqvnyuEpk2ZvHxG/rRGGQ2nkt9K
	 hljksoNr9guf9dixJxDE66mkZJTbKx+SxNCKoEPq7y4bC6U4K4uR4jaTmgjVUVyWQf1U+
	 s0w4ALta4S6pNSDYGPMzVbGt44Mkka0XOl6QcIbe75NPIFxNOeK9D4C/Xs33km0U0e/0R
	 KGsMuhFwA9P0eTGvEzoE+ebi8FPpxTUCJdPF1TbpK1znVfOKEQMhY2YMh6M4wwdZrux0K
	 Ck/h3ovfmONbc2qJomnE4dXw3qK+C/Xbfb0l5yC2o+cU7XaSZNZBLt4mbHFVZC3qezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UmuYBjK03SvDwsJmJ6AZrKrCI48NJGfK0uWrDC/DnIQ=;
	b=ZK2pMPYIzz6EemZR4TQohRIjTG61PBxkmVtqZYQFtX18OQu09cYxrWzTGs7BiSnSElmn
	 tuL3WUlfq+fAkibQPEXMmvI5o14B5yobQUGsvmPa8h9UfjpyxOZ9WAM4lnxgSyZ8DBMak
	 VVJCGRrdeP5a43cXsU0BB1/5D0OOBFQgUxkHvvBTcoRu95YSqjAc6elybEeRf5x8HBCF1
	 GmlDaL0OC1gC4oW9EXe7mqWVvFnV6oVcyz+Mg1MauUB2gdYYIpskAaEar3OSyhAVn3K1n
	 VuX+ocegexlL2gnFf9J6mRlybM7mwrjEMuHS0T2njDUq5UXZLlVSPKS4hutnSen0mfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDEypcaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D646606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDEypcaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9EF1F00936;
	Wed, 16 Dec 2026 12:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424363;
	bh=UmuYBjK03SvDwsJmJ6AZrKrCI48NJGfK0uWrDC/DnIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aDEypcaT76bb77j2XinJMQYgcXLDifmBpjmZ0g2CokO/YyYYfO4MPwJ7rGv6QREbb
	 9uOmDqIORCIL61w1Dv1FQyDSdbS6O3KKYcBaDRU0494bPYY3PH4/SE9Ag6w2gLPvQT
	 4YZaqGr2kOPMmiKuXvnlMMC7sxgBRL3yQPsf8HavmrvjVsx5e07n5VTtSf2UdwnHKe
	 uTkaGzxrDkjavRHiO0FtHMDljJ8vLhz+Dd+a8cWi2qrhLnZohMG63TR8ASCvNXdShb
	 iFI+zO2RHXIZ1flXRMf+jkaCfWnw39QALr/aYqYV9MUgrVXTOwJBDPTt1hqCTfOJ3V
	 1KWzE7QoraxTA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bin Luo <luob87709@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tracing: Sync and disable fsnotify_work before removing trace instance
Date: Wed, 16 Dec 2026 07:32:42 -0500
Message-ID: <20261216123210.2889627-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121530-gleeful-occultist-e3ef@gregkh>
References: <2026121530-gleeful-occultist-e3ef@gregkh>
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
[ sashal: Inlined cleanup in __remove_instance() using cancel_work_sync() instead of disable_work_sync(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 060c3fa4d2d1b..39d6799cc3410 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1754,7 +1754,7 @@ late_initcall_sync(latency_fsnotify_init);
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -9720,6 +9720,14 @@ static int __remove_instance(struct trace_array *tr)
 	event_trace_del_tracer(tr);
 	ftrace_clear_pids(tr);
 	ftrace_destroy_function_files(tr);
+#ifdef LATENCY_FS_NOTIFY
+	if (tr->d_max_latency) {
+		/* Only the IRQ work can queue fsnotify_work. */
+		irq_work_sync(&tr->fsnotify_irqwork);
+		cancel_work_sync(&tr->fsnotify_work);
+		tr->d_max_latency = NULL;
+	}
+#endif
 	tracefs_remove(tr->dir);
 	free_percpu(tr->last_func_repeats);
 	free_trace_buffers(tr);
-- 
2.53.0


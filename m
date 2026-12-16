Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424182;
	b=a/xF+G2O4nJ8AZHdyd++5d5X2W2HWt5TsHK0TUH6jhktZuENh9q18SjIO3QbsRR0yP94
	 u2l7FZAr2a5XWIgykhtOJa+mFkitORdQaS35Z/99NkqY/LcsklnDUqxnHPTqA3ENFNN2s
	 RpnqNH2E/+N7AMHmQzFXaOAw+9aTpHHFrhdQ7WuSYjv+l9aYX6tDLRJjvSSGj7JbxXMWb
	 PB/hJlwSKKk6lUwZ7lTfZbgzI78Wzt6DB2315alLUSOw5r8s+qwIqKWsOZzdNDlqLvsMw
	 palP3hMeh9IzgtYVKKpQPauPK4rW/bTEEADks/BwVDYEXWxZkCzKKGaQ4BxD+ky0cWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IDuQNLsugRoZknnHeLjp7Tjb5rdOkwK6H2GokQGKS+0=;
	b=SSgJh47ie9fYpV/V9EgG7/tdyLjYHmvdHRlNF5bEdvZIUedY+xR2jwBBxbOFSDpUybpp
	 7gLsOUR+YPFaJFOP0Srs6g/J14EA9eNu4qBa63xbJBCCXxty8ouSq53cSDOh4MxOitwoA
	 Xi5//w/PNGh+DL1k6nzfItQZ7ENKP5bYzBBzIpVGiOnDKJviQGVejpxvdi7usb/5M0jEC
	 4T9npKd8BFq7nsxfuWNGlxcpDUiDUrIRM1w43RhjUNwo7iwA7boJjyMsVzPxsxfkknIrZ
	 EKU6Mn9EzErUxDO+KZjRcvoVOROUC3MmZWdVxukGi7YaXWH2oVQ2SJb6T/6O8NDdUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEiaRaCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805CD606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEiaRaCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D081F01566;
	Wed, 16 Dec 2026 12:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424182;
	bh=IDuQNLsugRoZknnHeLjp7Tjb5rdOkwK6H2GokQGKS+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nEiaRaCv84kwefovAwXsGWSB/z6qoafrMZBJaU4TYEBi1icJ7L3rrhrtOMA4lFiw8
	 tcve9SPB2qR+gWGlPSTJrcWzPppGfLhJIFQvcaltz5Gr98LxAa0GpypheIzP0GT+75
	 qxxEgOEiAchx8F+gjoY2aNsKOTmA2UFrljjsff77Ju4BuCtLBANW6VmfVjloNwUO1i
	 p7c5lclkUubgKcrfL5n41IZjnzw8zjBWMUA7tJ6DOEgxEHFeVanPC1oWIevP8IKOWg
	 t+dF6tT4lrDNT/uSXAEfpt+D6UTv9ATbfqqp/JqoGEUzknLdDsdyIbQjmt0HqyxN3X
	 PEyduM01nIAQQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bin Luo <luob87709@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] tracing: Sync and disable fsnotify_work before removing trace instance
Date: Wed, 16 Dec 2026 07:29:40 -0500
Message-ID: <20261216122915.2835746-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121529-rehydrate-purebred-f9a8@gregkh>
References: <2026121529-rehydrate-purebred-f9a8@gregkh>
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
[ sashal: Used cancel_work_sync() instead of the unavailable disable_work_sync(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 20272952e5057..e83930a905d21 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1797,7 +1797,7 @@ late_initcall_sync(latency_fsnotify_init);
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -9713,6 +9713,14 @@ static int __remove_instance(struct trace_array *tr)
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


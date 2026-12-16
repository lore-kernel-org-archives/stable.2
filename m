Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423591;
	b=vBwtYWYRukfiTMglLDTHm7CGWadF+yXgLymMzU2uqdi5Uzbi4MfOpfza5vnnWkwHFwaP
	 Y/m9fuqd/BTLR+DDoCbYWF6rxT3/GwEng0UP1nRsCUTmajyOEvQO5246oUiP7mT1YOZH9
	 2nL8iqmy0vHOEfvsQYk3/x6Fw09rvLBEsPPpG02xjiGS8YIboJUydCy79a+1zIctlU2Ik
	 g4MDNe2/LG87+zRB0Z4S5sV+kFylUZOFii7Rv4P6EVAKs0DNjkmWOtC0EG5WL/EislXwa
	 7DYrzXcoVq+8alngGiun9rQ4WyidtMT/HXqqju+oXc/wRwvB9UYIN+HYhKp6I0fB24A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5xaMTBSgzq18kWWpjjtgs7WCfrt6Uz7cm/E0YyvLqgE=;
	b=mRcjvGr0N2q3DFtsk7jUsQ36MFUBKdd+px8jSdRWuzKuogwD11ok98SjnVO31PYZfd6p
	 yBfHGN9FctrJjmWtraVa6giWfrPtOt7yyFJ3qt7AWbC8ATGjqBw3xOgLN7HCcqYDphunY
	 lcqjyygu4HdwscGamVShWaYkHGijH2lLmOWeurg6bro1sOBDEWnIHLpuFi3ksnHIncQNa
	 WfP4FocQc20sJWttHitOww8j5YYkBpXeJ3rcI9hOIftbkGY+4APx88DnEyy2ffOIKh3qb
	 BS5OpLF+avQ5pduHbZyzZOqivNYtZOZtGKopfgqJqOSBbIYYADTqWvM2BRtR7ADQyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bf4YTi83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC30F606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bf4YTi83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0781F00936;
	Wed, 16 Dec 2026 12:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423591;
	bh=5xaMTBSgzq18kWWpjjtgs7WCfrt6Uz7cm/E0YyvLqgE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bf4YTi83GN50PDUvF91RgSwaxzlanbB8wVo28dzniEz2gpHhqJBL/vfa4nP/nAaP+
	 j0wD4mRRs2ztgFGtTdUP4u8abBIzAB31Pdho5vTL1ty+KyiC13sFE84SDw7l67vkve
	 dFj8cgp9dbyl1E3VnGoHXWeqakCr57kB6hB0OeoizkSwHjgNbroA/mPuO1leBE2K02
	 69cC6I+fsqln9aXRYsYhf/xWc/1WrR0k4lZv1gzTlzuuWDtBYzeL4kGYXuoMD0QNlg
	 ze8Qs1hpXVCJK5BXExiJxvze+SsKciw+bcDOM1lGTeArTl7PnETdYo5v8dUSRWmkmh
	 hOYyKmAs7EDiA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bin Luo <luob87709@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] tracing: Sync and disable fsnotify_work before removing trace instance
Date: Wed, 16 Dec 2026 07:19:49 -0500
Message-ID: <20261216121849.2807463-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121528-october-keenness-0eb0@gregkh>
References: <2026121528-october-keenness-0eb0@gregkh>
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
[ sashal: Inlined cleanup in __remove_instance() because directory creation can only fail before the latency file is initialized. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 1375e6d9d8378..f7b772c2f2f63 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1937,7 +1937,7 @@ late_initcall_sync(latency_fsnotify_init);
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -10376,6 +10376,17 @@ static int __remove_instance(struct trace_array *tr)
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


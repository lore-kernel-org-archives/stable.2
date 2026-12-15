Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351151;
	b=loOPGFWrdNMq2c3qWP1W0A6Y2/7pQMh//gWKjQhO72QqQ5Qy1BF+E6Uhup7f4qdWkazt
	 zThIWlUoPUahtMPWMBeXVXIvdF7o9Cs8rfumqkNzDeewSquJJm6Phb5VwKWRV8H49LVJb
	 oi4iNhm8n7Yp5gXf4NYnOkDlKp13oD0b/erkN+vpXLyWyEjnoKvNyEoNJujk9QuRUgycG
	 gi3UcsO46CLYDUNlQIELg0lSeO3V7yHymKKg8UeZlTdlN+aA3nCVC4pg1HAJ7uM/j37XA
	 ZvCl9zIfDUxnaIN8sSRvrXg7w6bSi5gsewuqx4IbMHA+t1fqvqU8PXiqLLtLVOSYklg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QWxlbCrEpJO4CDDqv5LnVDX61+GQEjFcj5jNexybGrQ=;
	b=faqP1uzu/cJH2Dbury+XwFkT6Zqzmo3vzZ0zil7zfoRIvvzLJVWVsFSRER7WxoSPEUgD
	 uP0a+lhNh9hF5KuC7t22RiKLTjWMVggOsx3G/dxu+yVSkDZxTixF1gvO+tTFBcCtOP46T
	 it4rMXRMY5jWHSiLA2HOdpWZy9+Sdt5Jtwcg31xTjGT89sitSEowEAm4dV6fdodj7NxKY
	 zFckGRWQPMIVqxIJzsO36Tu6HoeL9zC+83n6o4j4qlBrMme0cLudt0zGgpSrK8FdBlHw4
	 yEn/XNIG0rCncxijTxv/qzcTouott5zJFABdlDFB8IIHeXla+Bmo7405HM3G1yHNPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJW92MOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B28606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJW92MOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9471F00936;
	Tue, 15 Dec 2026 16:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351151;
	bh=QWxlbCrEpJO4CDDqv5LnVDX61+GQEjFcj5jNexybGrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iJW92MOGqrlHmyuBcJDa/+c8H/PMdSbDAF4bnsGDc8WqIxWxCaDVdUJbzSuvilHn/
	 fwkleeEzPN9InWFP7ghbnEQ0SE8vGjekFNvtq+b6D/7/5tXkEDRYVwISIjKSdung9r
	 THT6/gCvqau8dorIlTUmFG7fe9F0CG7scb6ygv2/wa8/wV69qfwnHKp2s7shGr+QG7
	 ub3f8BvtVPANIrNFdac0v81o/Jyn/lqEBjwaguvrOk3zGYw/872zDEFrmlPiH3PDN6
	 AtkgAJkz5BRtOnjHCYBmkIaKHcesfqV+q5KI1vI8C1z4kouMcnuqorBiEB+j1ZGWvf
	 d3QfF/bIeLVEA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue
Date: Tue, 15 Dec 2026 11:12:29 -0500
Message-ID: <20261215161206.164612-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121546-lance-postcard-31f0@gregkh>
References: <2026121546-lance-postcard-31f0@gregkh>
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

From: Tao Cui <cuitao@kylinos.cn>

[ Upstream commit 2f7928516314f37d7cb334675656b4412edc8be3 ]

select_task_rq() sets WF_RQ_SELECTED and ttwu_do_activate() maps it to
ENQUEUE_RQ_SELECTED so enqueue_task_scx() knows whether ops.select_cpu()
ran. wake_up_new_task() also calls select_task_rq() but activates the
new task without the flag, so on the fork path ops.enqueue() never sees
SCX_ENQ_CPU_SELECTED and SCX_EV_SELECT_CPU_FALLBACK never counts a
fork-path fallback: a misbehaving select_cpu() leaves no trace in the
counters, and schedulers testing SCX_ENQ_CPU_SELECTED run a redundant
select_cpu_dfl() on tasks select_cpu() already placed.

Set ENQUEUE_RQ_SELECTED on the initial enqueue when select_task_rq() was
called, matching the wakeup path. Only sched_ext consumes the flag.

Fixes: 9b671793c7d9 ("sched_ext, scx_qmap: Add and use SCX_ENQ_CPU_SELECTED")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Adjusted context in wake_up_new_task() to preserve the existing CONFIG_SMP guard and rseq_migrate() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index a041e50f3ce8a..133f0acd0cf80 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4858,6 +4858,7 @@ void wake_up_new_task(struct task_struct *p)
 	struct rq_flags rf;
 	struct rq *rq;
 	int wake_flags = WF_FORK;
+	int en_flags = ENQUEUE_NOCLOCK | ENQUEUE_INITIAL;
 
 	raw_spin_lock_irqsave(&p->pi_lock, rf.flags);
 	WRITE_ONCE(p->__state, TASK_RUNNING);
@@ -4873,12 +4874,14 @@ void wake_up_new_task(struct task_struct *p)
 	p->recent_used_cpu = task_cpu(p);
 	rseq_migrate(p);
 	__set_task_cpu(p, select_task_rq(p, task_cpu(p), &wake_flags));
+	if (wake_flags & WF_RQ_SELECTED)
+		en_flags |= ENQUEUE_RQ_SELECTED;
 #endif
 	rq = __task_rq_lock(p, &rf);
 	update_rq_clock(rq);
 	post_init_entity_util_avg(p);
 
-	activate_task(rq, p, ENQUEUE_NOCLOCK | ENQUEUE_INITIAL);
+	activate_task(rq, p, en_flags);
 	trace_sched_wakeup_new(p);
 	wakeup_preempt(rq, p, wake_flags);
 #ifdef CONFIG_SMP
-- 
2.53.0


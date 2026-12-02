Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191275;
	b=RjBzoYHUDoug+CimzuWv09Y+fdY7sdVK26VOGlz1uuVKYCUbK5r2BIyYH6s5VAu8MZxC
	 SmZ/j/mvJJ0qSQw8dTsys5a1udQKOfQC/n4PScx2u/YZYfVir+MzxGXMgkbI9uqEQpwXe
	 CM/EYGXr8cTsLSaTNioLeGXdVodcu2lnLVkHIWRNU/G3+d9G5mf3yNqPhEGGhnDQn82pP
	 OjLfgZKfDkeX8SVPFPLiPjjcrFWcUwBGqYPKAzRwcSV6fCqGQGVQQquM8/O4TCnf+4xIE
	 asafj9igDmJHIrvJFmHCkY/QRBbOUYJkKpHLo7CMp5sRJvXjkJ389lFf/9DDRcAVSMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=o7ptPQtV/EADqIiEN5RgsBw4jnCyJccvQqCQOD1EJkg=;
	b=iOhqjo4IVm7N3V59CLchV4RKNSzAbYCnWgACpShSJfMmeOKOLAMz/VLZ6JSjBSjs+o9N
	 qGjpNRXJYQR7iXXFj7x6eJ2eetSyEHzdEDvqPhY9PAelE6IgsBRIwVynMBkk0tf5blhMu
	 YOsDTRcG1YYM0Hg/p3xybtDAGuU6BWSdJz5EPpaoSoYvKfiEzOGZNMUSJq6YMOL5UclH+
	 7YNQcvGh9YpKH0/MSxQQ4B+iCbuuK+L0ngLKFKmo1MEIMoUVNCpiFZenMNnH830pAKZCF
	 mLAtsXIWDiVszH1CHWZk6+QIN0rhq1LGxBgYx2GFX9dgkf4U3TzfkdvI/yQeDlV/DWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="MmCm7Ke/";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AEA606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 06:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MmCm7Ke/
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14793058eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 22:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796191275; x=1796796075; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o7ptPQtV/EADqIiEN5RgsBw4jnCyJccvQqCQOD1EJkg=;
        b=MmCm7Ke/NEgAzU4fG7ZGbkv1DcPcvjq7aI6CNVCKhBV1xZecz0J7XunoKO4qTD05FS
         CpxcdW2/YnRMmTL03xTLogHQaMSV4TgAxjieXkUFrTOm3iOYu7/rDCpE2nJn/yRQdYuN
         3WcGjCrEScTe5TO/6IjSu7VfgyPU6hlLBkjK+EkRRXexggWAnmc+ReBlbTkCCoV7lYTH
         rPTShr3p1sdLOcu8MJI+NQnr2JzOzYYG5SBbjtQeg/rovbqNJ9SEzEuBnsTAieDanqLU
         7DFsrIjD7rCKvKH0TQlEx49c7+EmHFyc7jOlM8da5UeKEFkXsqbXipRPCOC4PaNNQnZI
         WYlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191275; x=1796796075;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o7ptPQtV/EADqIiEN5RgsBw4jnCyJccvQqCQOD1EJkg=;
        b=PfsvOH954O95JMhBhQM2eEVcJB8Yt6+WVxnjU1dKwIkmmTelWo4Pf/HBPoNTebvW4B
         pxrW1+pbimG+665T+nS5y9/beZiCArClVUZGaiAKU2dw4BvTQzoDMzlIBvW2vtGtjfLR
         bWshSJGKToKf2D3A0gFjfGjN7jeVMuhLGK3b8NHPhxZUAzmN0AKTSziYBfokVhTjHCeQ
         6w/ojmGNWEMv+R7zJiokw8TTU5M9fDQfLUkOmpT5QjfCg9M4MT6pBjJsXsYzosL4U7o5
         xJG/rxeLyUxh1CyuWPLf94umEtcK3pM7WXT/dycrdIZoebYLqnc4vY6QNoECrs5BPWgv
         PXdg==
X-Forwarded-Encrypted: i=1; AL+hErEl4q89HhLDxCU2Q69vQ7IM+IfoHsok9s05+1vP3OGX5VjM/u0j78T+L/uhat3iMyX1Pk3I4sI=@vger.kernel.org
X-Gm-Message-State: APuU4Z85RttUUq4HLlMkC6fmRGzJAS+3jRlq7j/mbUIl/Un+U3HG3SJv
	Ay1Tj+kkTMG+pM8LLOD++g0Xj5WwRS+ZoP6uiL5iwCCFeqr2Oy+2h1idEFhE2h9i2UZ6xf7Q6kr
	+xzxqw+Y0m1S/rQTKMw==
X-Received: from dlgw3-n2.prod.google.com ([2002:a05:701a:cc83:20b0:184:b43a:63ac])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b55ff0e104mr34403726c88.31.1796191274162;
 Tue, 01 Dec 2026 22:01:14 -0800 (PST)
Date: Tue,  1 Dec 2026 22:01:13 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202060113.1950478-1-penghuang@google.com>
Subject: [PATCH v3] sched_ext, sched/fair: Drain blocked load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Tasks that exit or migrate while sleeping queue their PELT load and
utilization in cfs_rq->removed rather than deducting and propagating
immediately. When scx_enable() switches all fair tasks to sched_ext,
switched_from_fair() only visits cfs_rq chains that still hold live
fair tasks, leaving unvisited leaf cfs_rqs undrained in rq->cfs.avg.

Once __scx_switched_all is enabled, scheduler_tick() skips
sched_balance_trigger() and fair_sched_class is bypassed, freezing
blocked-load updates. Stale rq->cfs.avg.util_sum can then combine with
active RT/DL util_sum in update_idle_rq_clock_pelt() to exceed divider,
inflating rq->lost_idle_time and stalling rq_clock_pelt().

Export __sched_balance_update_blocked_averages() and call it on each
CPU in scx_enable()'s per-CPU scx_switched_all() loop so pending
cfs_rq->removed entries and task-group propagations are drained cleanly.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Cc: stable@vger.kernel.org
Signed-off-by: Peng Huang <penghuang@google.com>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
---
Peter, Tejun mentioned on v2 [1] that this looks fine to go through
sched_ext and asked for your ack on exporting
__sched_balance_update_blocked_averages() -- resending as a standalone
patch after dropping v2 patch 1/2.

Changes in v3:
- Drop v2 patch 1/2 (clearing residual _sum in update_tg_cfs_*()) per
  Vincent Guittot and resend as a standalone patch.
- Collect Reviewed-by from Vincent Guittot.
- Rebase onto sched_ext/for-7.4-fixes.

Changes in v2:
- Drop the pelt.h workaround from v1 and reuse
  __sched_balance_update_blocked_averages() in scx_enable() under
  scx_switched_all() to drain remaining blocked fair load (Vincent
  Guittot, Tejun Heo).

[1] https://lore.kernel.org/r/322ab097a3e7c2dbae960aee2e8b4573@kernel.org
v1: https://lore.kernel.org/r/20261122015729.2512645-1-penghuang@google.com
v2: https://lore.kernel.org/r/cover.1795462673.git.penghuang@google.com

 kernel/sched/ext/ext.c | 9 ++++-----
 kernel/sched/fair.c    | 7 ++++++-
 kernel/sched/sched.h   | 1 +
 3 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4139b90d37fb..a8c22249d2a9 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -9086,11 +9086,9 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		static_branch_enable(&__scx_switched_all);
 
 	/*
-	 * Detach the fair_server bandwidth reservation now that the switch
-	 * is fully committed. In full mode (!SCX_OPS_SWITCH_PARTIAL) no
-	 * task will ever run in the fair class, so give that bandwidth
-	 * back to the RT class. The matching ext_server attach already
-	 * happened earlier; this only releases bandwidth and cannot fail.
+	 * Detach the fair_server bandwidth reservation and drain any
+	 * remaining blocked or removed fair load now that the switch is
+	 * fully committed and periodic fair blocked-load updates stop.
 	 *
 	 * In partial mode keep fair_server attached.
 	 */
@@ -9101,6 +9099,7 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 			guard(rq_lock_irqsave)(rq);
 			update_rq_clock(rq);
 			dl_server_detach_bw(&rq->fair_server);
+			__sched_balance_update_blocked_averages(rq);
 		}
 	}
 
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cfc982205b98..aa43808eb7e7 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -11623,10 +11623,15 @@ static unsigned long task_h_load(struct task_struct *p)
 }
 #endif /* !CONFIG_FAIR_GROUP_SCHED */
 
-static void __sched_balance_update_blocked_averages(struct rq *rq)
+/*
+ * Update blocked PELT averages for RT/DL/IRQ and fair cfs_rqs on @rq.
+ * Caller must hold @rq's lock and have updated @rq's clock.
+ */
+void __sched_balance_update_blocked_averages(struct rq *rq)
 {
 	bool decayed = false, done = true;
 
+	lockdep_assert_rq_held(rq);
 	update_blocked_load_tick(rq);
 
 	decayed |= __update_blocked_others(rq, &done);
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 017ebb5308df..a40e952f816d 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2958,6 +2958,7 @@ extern struct task_struct *pick_task_idle(struct rq *rq, struct rq_flags *rf);
 extern void update_group_capacity(struct sched_domain *sd, int cpu);
 
 extern void sched_balance_trigger(struct rq *rq);
+void __sched_balance_update_blocked_averages(struct rq *rq);
 
 extern int __set_cpus_allowed_ptr(struct task_struct *p, struct affinity_context *ctx);
 extern void set_cpus_allowed_common(struct task_struct *p, struct affinity_context *ctx);

base-commit: b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70
-- 
2.56.1.839.g22a8290db9-goog


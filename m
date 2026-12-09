Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787325;
	b=dqFgUBEYPrL2jRAHBKMN3cuqVadJDLM8giT0LJnRFSE8sQvGEK5U8rmxmrpw0w45xZUo
	 kVXPok0t4NRmcke/MIgKtG/8if1XsJH4DwNOiDa9ZXz15zcu4K2vqTxCLUbZu6Thfal0i
	 6iRIjlsc8ub1A/M7BHZldV5quHpzgdP7EpbV8Wdse0vgQrzpsfwy38fwlIFEyXPmlyl2I
	 8wR8MmMOlLjY93AgXOneM946bpqJvDRgjp4PYfD4XVSOGBFcA8emo6OyjgeclVrrK99up
	 65f1wlCUGj6yDJuh4UfdtImYyodtjMRyGvbCh2/sL9DeTZiHimu+QoHH+dFMv54E5nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5fI6KTFRVjZmbGCxSOr7hA+TO4Al596J36IOX1s6I+s=;
	b=0JyLZ3JTp9nL+EB0IsqAUuZ0iFiIuHOmNDfM3Eg55utxK70XHKLRRCJK2zPPLzUGc0mM
	 ANKGR/h4witX1iQW2cftL2ITxPYcE/fL9nz2RBYi4e8LSIXSUhMW2UuhLY3LpgZMFO25o
	 LuhqaswK25RHupFb+iHJde1b6LvLkTt0DH32CSfKuYngclWCin7H1HjrrlhLmU1tpxKbI
	 lHdvi/YgmEd2UlcvZMJhaK+r06HndsZs3kBNo8A9LXFgBz8NnuYRdi4x0DKyrb1e10iNt
	 NrQ3a6U0ybiFTP0mwz9dgU0RGgk4c+pcHVPk2Gm9mfujTvDNrTfp9qcio2HfYpodh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f09Wy355;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC0C606A685
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC0C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f09Wy355
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so1013234eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 19:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796787325; x=1797392125; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fI6KTFRVjZmbGCxSOr7hA+TO4Al596J36IOX1s6I+s=;
        b=f09Wy355bZqgaRq0XfysdR5+aw4oEYUIa1lbC4c9wNXaYWL5zeArZp/d6YkO/ZzYDE
         Ld/pcnF1eJgQv4qHDVqRLUYwqr0aNObJJSiP1Zue4ANndFB/+Dp3c5lKeWOR0kdxyCpc
         k2yGoqa6jK0X5BkZLRx6FEHgU/vo2RetJd48h1IjvUCg6293zYIHY4wE86uYl05JstHQ
         a1x2R5vTsqFh7Zuz0VneX4Sqf6C1CNzXNPphas+v6+p1f37bS33CY9xfqSgEy/ffZrxk
         Zn1woQnrcOsclN7lqJ5/iT4mTdq8eloWGbFAWGyvUL4Kyj/M1IlU8zSb8it8xJh8fblk
         E95A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787325; x=1797392125;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5fI6KTFRVjZmbGCxSOr7hA+TO4Al596J36IOX1s6I+s=;
        b=w/GBI2W2KRqyBz/V/wkgAM+dqgdXXFuLXyrb3/x3e6w+qEROV1BjAh8G5sC7nokg3g
         GQHHV/+q82Zt7GwxDEv8sZ8jeKK1xma/pSA2S/L0GSUHDzYTH9mvZqbYP+YMe6OQUDLa
         U6bAQVFt5JHSQKbUTEAhpwuTDoSEe63TE7UO0NB46mpMNBI9GTHtxsF81VUL6/s6Lz3m
         Udmyf83vavtvHzy0But0QvK+4SNCUA3JhcxmxXkWboOJjL3YEt5FoFHYCtZTvzh6Ng7G
         GwDsrCDptsCCFOYa3vXDmPy1JClCKPI0ckO2Dygpy2kaX0zxlIFuNOmjYhuRo8F8Sa70
         PrIw==
X-Forwarded-Encrypted: i=1; AL+hErGjG6ZPoGjsPtahf37OgAV/j7WFUu67DFsqOADDenj9Gr598LZKNxOffpApYPZey4o2arxir00=@vger.kernel.org
X-Gm-Message-State: AB4q+uHod7Zd8xi0Mblm8Mcx7doTnLMm6Ix1rG/TbYhUN5v3D31UrT42
	2QGj3C56RrygayLCcRr4lBfVDRlu/3qabb1p6xDP0tIF5Wp1NM2WydED6c2JYR5S9dI5ePQLkJ9
	s/JSic9XnafgwqTGcgQ==
X-Received: from dyblz41.prod.google.com ([2002:a05:7301:1629:b0:36a:209:2e4])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:87cf:10b0:387:3248:15d4 with SMTP id 5a478bee46e88-389bc226be8mr1330624eec.4.1796787324446;
 Tue, 08 Dec 2026 19:35:24 -0800 (PST)
Date: Tue,  8 Dec 2026 19:35:23 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209033523.680024-1-penghuang@google.com>
Subject: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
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

When scx_root_enable_workfn() switches all fair tasks to sched_ext,
switched_from_fair() detaches every live fair task (runnable and
sleeping) and propagates the removal up to rq->cfs.avg. No fair tasks
stay attached to decay.

Tasks that exited or migrated while sleeping before the switch leave
their PELT averages in cfs_rq->removed instead of subtracting them
right away. If a cfs_rq has no live fair tasks left when the switch
runs, switched_from_fair() never visits it, so those removed entries
stay in rq->cfs.avg. Once __scx_switched_all is set, sched_tick()
skips sched_balance_trigger() and fair_sched_class is skipped, leaving
the stale rq->cfs.avg.util_sum frozen. In update_idle_rq_clock_pelt(),
it can combine with active RT/DL util_sum to reach divider, inflating
rq->lost_idle_time and stalling rq_clock_pelt().

Make __sched_balance_update_blocked_averages() non-static and call it
once per CPU after enabling __scx_switched_all. A single call is
enough: __update_blocked_fair() walks leaf cfs_rqs bottom-up (or
updates rq->cfs directly when !CONFIG_FAIR_GROUP_SCHED), subtracts
pending cfs_rq->removed entries, and propagates the updated
util_avg/util_sum to the root rq->cfs in one pass. It does not need to
be called again until rq->has_blocked_load == 0; that flag can stay
set from RT/DL/IRQ/hw averages or small rounding residuals.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Cc: stable@vger.kernel.org
Signed-off-by: Peng Huang <penghuang@google.com>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
---
Changes in v4:
- Rewrite subject, changelog, and ext.c comment to describe the one-shot
  flush and propagation of pending cfs_rq->removed entries instead of
  decaying blocked load until has_blocked_load == 0 (Peter Zijlstra).
- Keep the existing fair_server comment in scx_root_enable_workfn().
- Fix stale function names in the changelog (scx_root_enable_workfn(),
  sched_tick()).
- Rebase onto sched_ext/for-7.4-fixes (c65f28c86c4b).

Changes in v3:
- Drop v2 patch 1/2 per Vincent Guittot and resend standalone.
- Collect Reviewed-by from Vincent Guittot.
- Rebase onto sched_ext/for-7.4-fixes.

Changes in v2:
- Drop the pelt.h workaround from v1 and call
  __sched_balance_update_blocked_averages() under scx_switched_all()
  (Vincent Guittot, Tejun Heo).

v1: https://lore.kernel.org/r/20261122015729.2512645-1-penghuang@google.com
v2: https://lore.kernel.org/r/cover.1795462673.git.penghuang@google.com
v3: https://lore.kernel.org/r/20261202060113.1950478-1-penghuang@google.com

 kernel/sched/ext/ext.c | 5 +++++
 kernel/sched/fair.c    | 7 ++++++-
 kernel/sched/sched.h   | 1 +
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..b9e6ed8ea585 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -9117,6 +9117,10 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	 * back to the RT class. The matching ext_server attach already
 	 * happened earlier; this only releases bandwidth and cannot fail.
 	 *
+	 * Also flush pending cfs_rq->removed entries on empty cfs_rqs
+	 * and propagate them to rq->cfs.avg in one pass before
+	 * periodic fair updates stop.
+	 *
 	 * In partial mode keep fair_server attached.
 	 */
 	if (scx_switched_all()) {
@@ -9126,6 +9130,7 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 			guard(rq_lock_irqsave)(rq);
 			update_rq_clock(rq);
 			dl_server_detach_bw(&rq->fair_server);
+			__sched_balance_update_blocked_averages(rq);
 		}
 	}
 
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cfc982205b98..0cd857ec4c3c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -11623,10 +11623,15 @@ static unsigned long task_h_load(struct task_struct *p)
 }
 #endif /* !CONFIG_FAIR_GROUP_SCHED */
 
-static void __sched_balance_update_blocked_averages(struct rq *rq)
+/*
+ * Update blocked PELT averages for fair and other classes on @rq.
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

base-commit: c65f28c86c4b80643df67e5835c2f6fc3e9dbefa
-- 
2.56.1.987.g2ec0ab4260-goog


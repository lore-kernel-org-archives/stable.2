Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340351;
	b=DSOFToCE1McRhkp9FbwwNFbmpQ2fWYLGSFrTXSx5lY5te3iWgq1nZrGjxnp1ue1bkIJA
	 l9G4iYLg1+k1vpBs3PV74o9Mq+mIX4Pj+IKrWMIo12xqoa1tt1xUkUAgT7Ijlz4UeQrpJ
	 Y4PvlX3R38d6JUqigUoa13AHr7n9WFARMf1FAl54XcleuFq2LrKPGn3gHqxS38J/i4wyF
	 G2aaqlUpukNwI9RrnXkRGnkXULVqm1HAe6EF+bPvun/1dacNJDC30qzvpLlbW4NZmi2eo
	 0NC+LBj92cGYdDpfALMDiLQuX1AUNs7PLQ3ia3TjfIT4T8nPCFYHjX0IUqLJBxMyO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340351;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nZiHd1VIV2ITlI44ZPmHvAb66qf3/BGCG/TJnYR0PtA=;
	b=SJS+PgAj6x3Owf1WLLFvCMs38GKFZohA7IhgOxa3DOxcfbdMAnFuHm+HgNxzFyxK35Bz
	 Dh5ORFTyDAnbk/txKLTa+e4GwbopO6iDXACpEZmpLN9tCDk/b++oYcZiFkDy8+qQv8w89
	 YBAi6aqWDMPGstP2oSs48GxbFDn+njdg+TCQwZYkpKveXhdABrYHLJBTZblZHnSVsXFE7
	 EAH4MYBcc21m7EG/sbaU04tqG5wmkZH7b7nVin3+a+qS8HGLZ1oR+zty1yDNZQgIw1kTx
	 jdne53DicpK+a6SNd8E3937cKeIbNWX1rtgXd5XPlCJu8xevHPrk1/OokpIoJ4pzMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btcSxdkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A960606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btcSxdkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C7C31F00936;
	Tue, 15 Dec 2026 13:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340351;
	bh=nZiHd1VIV2ITlI44ZPmHvAb66qf3/BGCG/TJnYR0PtA=;
	h=Subject:To:Cc:From:Date;
	b=btcSxdkUApvs+1tT4+qSZyvUW8/jgP6kXyLiA+UvgsPFqnSiJSppU7ddltjIs0M23
	 Szxa6wDr58cpnipi/Yb7LBNBnId4qLnaPxE4pp6S6tyVacI68J3OWSGCcFCJLjar8y
	 14kvdsGVNJce+Nm4rcmf69lXvdwCdwOTi2GaSIek=
Subject: FAILED: patch "[PATCH] sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue" failed to apply to 6.12-stable tree
To: cuitao@kylinos.cn,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:02:46 +0100
Message-ID: <2026121546-lance-postcard-31f0@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 2f7928516314f37d7cb334675656b4412edc8be3
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121546-lance-postcard-31f0@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2f7928516314f37d7cb334675656b4412edc8be3 Mon Sep 17 00:00:00 2001
From: Tao Cui <cuitao@kylinos.cn>
Date: Thu, 12 Nov 2026 22:49:34 +0800
Subject: [PATCH] sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue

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

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 04b62c16fa8c..f7a452123ef5 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -5016,6 +5016,7 @@ void wake_up_new_task(struct task_struct *p)
 	struct rq_flags rf;
 	struct rq *rq;
 	int wake_flags = WF_FORK;
+	int en_flags = ENQUEUE_NOCLOCK | ENQUEUE_INITIAL;
 
 	raw_spin_lock_irqsave(&p->pi_lock, rf.flags);
 	WRITE_ONCE(p->__state, TASK_RUNNING);
@@ -5029,11 +5030,13 @@ void wake_up_new_task(struct task_struct *p)
 	 */
 	p->recent_used_cpu = task_cpu(p);
 	__set_task_cpu(p, select_task_rq(p, task_cpu(p), &wake_flags));
+	if (wake_flags & WF_RQ_SELECTED)
+		en_flags |= ENQUEUE_RQ_SELECTED;
 	rq = __task_rq_lock(p, &rf);
 	update_rq_clock(rq);
 	post_init_entity_util_avg(p);
 
-	activate_task(rq, p, ENQUEUE_NOCLOCK | ENQUEUE_INITIAL);
+	activate_task(rq, p, en_flags);
 	trace_sched_wakeup_new(p);
 	wakeup_preempt(rq, p, wake_flags);
 	if (p->sched_class->task_woken) {


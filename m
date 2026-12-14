Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234488;
	b=4UDoC9uwmJny0T2fbsdqcZm+jlXyFWyUC6RIqGOezf/eq2XB7urWvhJ8Tjg/CjAPSv6Y
	 k5Ta+StyBPM/EQQWFDku6FAv2/VCFitMm2cNgj0m1HGYFB92rsnkblXWpYnJ1uvsMBNmm
	 9TsoEkr1N3kv5O+0MpbPbypi8jslMF9b+mLDmQygYlEk9kVE86xToZz5NQMN++0djfpvg
	 mlL9Lhtdzwms8mU0Vb1gKsLW/CEJKY7kx9wQuZ2zR8n2jkRWMY6uLxWL0VH0bJOdFCj2y
	 N78kkfR9No+ugeKrmtf+i3gnVr5c2q0AWgvymw/GyXeKsmjJhVbqcKxxzy3a3I1QZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234488;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6OJqETFnjWN3Ghg+BwhZIvdVGaKvD86AL3A2gkSV46c=;
	b=jRiy+ubkXyer4Dzc7L588WngFBo5/CeRtuy8mGZTU71bmMeLoNGEGBTI3m3tflpQ1Fkk
	 48AyCcxhr2+H1XkGVzn4fmZCajqDvWAALcpWtXDFLTw1BaNqAP0Mpu3y1T3H/TUvEMtaN
	 7+liCv3X+vSmehct/G99vSJLtVIy1AqQkq5o1TNmNlk5KBqIct4pBVcQirRnIHrHatVIR
	 waNcLJkjzLJobSMwn1ipHczkIiViM8cwRW8jBkV+ukG3avSnlluWV8xAMc9txzAoHF1bg
	 FwOCCY9fi9QUTIXdjrO5TdWFJVX5AcHws4rKZt/9hq5gLhmleLBR7FAmY6ZLZEb0GWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NUI0EUW5;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9A4606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NUI0EUW5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797234487; x=1828770487;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cTaMiOSHLsqpldlecXB/wUEtLUViRSs04H9icnOX+hU=;
  b=NUI0EUW5M+kKH5lqYbE8VIVVDpHfumZB+KBLxda+LTNMlzmgzKW/JcgV
   PX9i8toVb7FvVm4UhGzzn0bEqNoeb4z4VV7DJTnUfpQvXItAjHX7W/KgU
   SqfsJf2tLlkWW0BXsGfsTJPFq0sLsEKnPYTgUIL6exCcot2V5ztISa6Ai
   K9raSdTJn3oFKH8oCfcHBHVnve9kRerKz6TtlBQ3eL1gZkl4iXpyFeP4q
   e37EDKjY8pbT7iM8GWutrU60U/RqAuCAU1wmUTxGUKRvSJh5uB26GqUF8
   txX7v6whuLpIVLiHl0fJ0Zk31K710pkkTvdUh1EQdAMy2iAXQHd+nIAGn
   w==;
X-CSE-ConnectionGUID: lEbExQWuSNOKnObfy6+BJw==
X-CSE-MsgGUID: pP2bio0SSdGDC/QfGz4S4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="567465"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="567465"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:07 -0800
X-CSE-ConnectionGUID: TzCqB8yNRk2EkPrtgam1RA==
X-CSE-MsgGUID: HmrJb9YxR8i/A2H9JHp5TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16312711"
Received: from cyp05.fm.intel.com ([10.36.55.41])
  by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 23:48:07 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/xe/guc: Don't end a suspend wait while a GT reset is pending
Date: Sun, 13 Dec 2026 23:47:28 -0800
Message-ID: <572871c7c8a8bc9a56d97677b839ea8c4b08e698.1797228394.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797228394.git.shuicheng.lin@intel.com>
References: <cover.1797228394.git.shuicheng.lin@intel.com>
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

guc_exec_queue_wait_suspend_done() returns as soon as GuC submission is
stopped, assuming the GT reset completes the pending suspend when it
walks the queues. But submission is stopped before the walk, and a
suspend can also be issued after it. The caller then resumes a queue
whose suspend is still pending:

  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)` failed!
  ... hw_engine_group_resume_lr_jobs_func

Drop the stopped check and wait for the suspend to complete, or for the
queue to be killed or wedged. A suspend issued after the walk stays
queued and is processed once submission restarts.

So that a slow reset doesn't time the wait out and ban the queue, first
wait for an in-flight GT reset to restart submission, then restart the
suspend timeout. Bound the total time spent waiting for resets to one
suspend timeout, so a stuck reset can't block the preempt fence worker
or the hw engine group indefinitely. Wake the waiter when a queue is
wedged without a reset, and when a suspend completes or a queue is
killed while submission is stopped. When undoing a failed mode switch,
skip a queue that is already reset or banned, e.g. by the failed wait,
instead of waiting for it again.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_gt.h              |  12 ++
 drivers/gpu/drm/xe/xe_guc_submit.c      | 148 ++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_hw_engine_group.c |  17 ++-
 3 files changed, 159 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt.h b/drivers/gpu/drm/xe/xe_gt.h
index d4784e49420f..9a80ab5bae74 100644
--- a/drivers/gpu/drm/xe/xe_gt.h
+++ b/drivers/gpu/drm/xe/xe_gt.h
@@ -80,6 +80,18 @@ static inline bool xe_gt_wait_for_reset(struct xe_gt *gt)
 	return flush_work(&gt->reset.worker);
 }
 
+/**
+ * xe_gt_reset_in_flight - check whether gt's async reset is queued or running
+ * @gt: GT structure
+ *
+ * Return: %true if the reset worker is pending or running. This is only a
+ * snapshot, the caller must tolerate the state changing right after.
+ */
+static inline bool xe_gt_reset_in_flight(struct xe_gt *gt)
+{
+	return work_busy(&gt->reset.worker);
+}
+
 /**
  * xe_gt_reset - perform synchronous reset
  * @gt: GT structure
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index b384948d842f..3df84cdaf4f8 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1417,6 +1417,8 @@ static void disable_scheduling_deregister(struct xe_guc *guc,
 			       G2H_LEN_DW_DEREGISTER_CONTEXT, 2);
 }
 
+static void suspend_wait_wake(struct xe_exec_queue *q);
+
 /**
  * xe_guc_submit_wedge() - Wedge GuC submission
  * @guc: the GuC object
@@ -1442,8 +1444,11 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
 	if (xe_wedge_mode_is_no_reset(xe)) {
 		mutex_lock(&guc->submission_state.lock);
 		xa_for_each(&guc->submission_state.exec_queue_lookup, index, q)
-			if (xe_exec_queue_get_unless_zero(q))
+			if (xe_exec_queue_get_unless_zero(q)) {
 				set_exec_queue_wedged(q);
+				/* Wedged ends a suspend wait, see WAIT_COND */
+				suspend_wait_wake(q);
+			}
 		mutex_unlock(&guc->submission_state.lock);
 	} else {
 		/* Forcefully kill any remaining exec queues, signal fences */
@@ -1993,10 +1998,23 @@ static void suspend_wait_wake(struct xe_exec_queue *q)
 	 * prevents the VF migration worker from being starved during
 	 * scheduling.
 	 */
-	if (IS_SRIOV_VF(xe))
+	if (IS_SRIOV_VF(xe)) {
+		wake_up_all(&guc->ct.wq);
+		return;
+	}
+
+	wake_up(&q->guc->suspend_wait);
+
+	/*
+	 * A waiter may be waiting on ct.wq for a GT reset to complete. Order
+	 * the caller's update of the queue state before the read of stopped,
+	 * pairs with the barrier in prepare_to_wait_event() after
+	 * guc_wait_reset_restart() has seen stopped set. If stopped reads as
+	 * clear here, xe_guc_submit_start() has cleared it and woken ct.wq.
+	 */
+	smp_mb();
+	if (xe_guc_read_stopped(guc))
 		wake_up_all(&guc->ct.wq);
-	else
-		wake_up(&q->guc->suspend_wait);
 }
 
 static void __suspend_fence_signal(struct xe_exec_queue *q)
@@ -2575,21 +2593,77 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
 	}
 }
 
+/*
+ * Wait for a GT reset in flight to restart GuC submission or to wedge the
+ * device, or for @q's suspend to complete or @q to be killed or wedged
+ * meanwhile, out of @budget, which is updated with the time left. Returns 1
+ * once one of these happens, 0 if there is nothing to wait for (submission
+ * not stopped, no reset in flight, device already wedged) or the budget runs
+ * out, -EAGAIN if an interruptible VF wait sees VF recovery start, or
+ * -ERESTARTSYS if it is interrupted.
+ */
+static long guc_wait_reset_restart(struct xe_exec_queue *q, bool blocking,
+				   long *budget)
+{
+	struct xe_guc *guc = exec_queue_to_guc(q);
+	struct xe_device *xe = guc_to_xe(guc);
+	long ret;
+
+	/*
+	 * Once wedged (or while a PCI FLR holds the wedge ref), the wait below
+	 * would end at once without using up the budget, and the queues are
+	 * only killed by the wedge worker, which may be stuck behind the reset
+	 * on the ordered wq. Don't wait for a restart then.
+	 */
+	if (*budget <= 0 || xe_wedged(xe) || !xe_guc_read_stopped(guc) ||
+	    !xe_gt_reset_in_flight(guc_to_gt(guc)))
+		return 0;
+
+	/*
+	 * xe_guc_submit_start(), wedging, VF recovery and suspend_wait_wake()
+	 * while stopped wake ct.wq.
+	 */
+#define RESTARTED \
+	(!xe_guc_read_stopped(guc) || xe_wedged(xe) || \
+	 !READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
+	 exec_queue_wedged(q))
+	if (blocking)
+		ret = wait_event_timeout(guc->ct.wq, RESTARTED, *budget);
+	else
+		ret = wait_event_interruptible_timeout(guc->ct.wq, RESTARTED ||
+						       vf_recovery(guc),
+						       *budget);
+#undef RESTARTED
+	if (ret < 0)
+		return ret;
+
+	*budget = ret;
+	if (!ret)
+		return 0;
+	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
+		return -EAGAIN;
+	return 1;
+}
+
 /*
  * Wait for @q's own suspend to complete: suspend_pending cleared, or the queue
- * killed / GuC stopped. With @blocking, wait uninterruptibly and do not handle
- * VF recovery (for callers that must complete on behalf of a possibly
+ * killed or wedged. With @blocking, wait uninterruptibly and do not handle VF
+ * recovery (for callers that must complete on behalf of a possibly
  * cross-process queue); otherwise wait interruptibly.
  *
+ * A GT reset in flight is waited for first, for a bounded time, see below.
+ *
  * Returns 0 on completion or -ETIME on timeout. Interruptible waits may also
- * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS (aborted by a
- * signal; suspend_pending may still be set, so callers must not resume()
+ * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS (aborted by
+ * a signal; suspend_pending may still be set, so callers must not resume()
  * without re-confirming the suspend).
  */
 static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocking)
 {
 	struct xe_guc *guc = exec_queue_to_guc(q);
 	struct xe_device *xe = guc_to_xe(guc);
+	bool stopped_retry = false;
+	long reset_budget;
 	long timeout;
 	long ret;
 
@@ -2605,14 +2679,42 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	if (q->vm)
 		timeout += msecs_to_jiffies(q->vm->preempt.min_run_period_ms);
 
+	/*
+	 * A GT reset is expected to take far less than the suspend timeout,
+	 * also on SR-IOV PF, so give waiting for resets the same budget as the
+	 * suspend itself.
+	 */
+	reset_budget = timeout;
+
 	/*
 	 * A kill does not clear suspend_pending, the queue may still be running
 	 * on the hardware, so exec_queue_killed() is what ends the wait in that
-	 * case and the queue is torn down asynchronously.
+	 * case and the queue is torn down asynchronously. Likewise for a queue
+	 * wedged without a reset, which is kept as is for debugging.
+	 *
+	 * Don't end the wait just because submission is stopped: that is set
+	 * as soon as a GT reset is queued, before guc_exec_queue_stop()
+	 * completes the pending suspends, and a suspend issued after the stop
+	 * only completes once submission restarts and its SUSPEND message is
+	 * processed.
 	 */
 #define WAIT_COND \
 	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
-	 xe_guc_read_stopped(guc))
+	 exec_queue_wedged(q))
+
+	/*
+	 * A suspend issued while a GT reset is in flight completes only once
+	 * the reset has restarted submission, so wait for that first: time
+	 * spent in the reset is not GuC failing to respond, and must not ban
+	 * the queue. A suspend issued before the reset is completed by its walk
+	 * of the queues. Bound the time spent waiting for resets, should a
+	 * reset get stuck, possibly on something the caller holds up.
+	 */
+	if (!WAIT_COND) {
+		ret = guc_wait_reset_restart(q, blocking, &reset_budget);
+		if (ret < 0)
+			return ret;
+	}
 
 retry:
 	if (blocking) {
@@ -2632,11 +2734,33 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
 		return -EAGAIN;
 
-	if (!ret)
+	if (!ret) {
+		/* Completed right at the timeout, not a timeout */
+		if (WAIT_COND)
+			goto retry;
+
+		/*
+		 * Likewise if a GT reset started while waiting: wait for it and
+		 * restart the timeout. Submission is stopped slightly before the
+		 * reset worker is queued, so allow one more timeout if it is
+		 * stopped with no reset to wait for yet, but no more: it may be
+		 * left stopped for good, e.g. after a failed resume.
+		 */
+		ret = guc_wait_reset_restart(q, blocking, &reset_budget);
+		if (ret < 0)
+			return ret;
+		if (ret)
+			goto retry;
+		if (xe_guc_read_stopped(guc) && !stopped_retry &&
+		    !xe_gt_reset_in_flight(guc_to_gt(guc))) {
+			stopped_retry = true;
+			goto retry;
+		}
 		return -ETIME;
-	else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
+	} else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND) {
 		/* Corner case on RESFIX DONE where vf_recovery() changes */
 		goto retry;
+	}
 
 #undef WAIT_COND
 
diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe/xe_hw_engine_group.c
index 418ff427ae30..921b23952f64 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
@@ -290,13 +290,15 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
 	 * resume() requires the suspend to have completed (suspend_pending
 	 * cleared) or it trips the !suspend_pending assert. So skip the resume
 	 * when either:
-	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
-	 *    and triggers cleanup, so the queue is being torn down; or
-	 *  - reset_status() is true: the queue was reset/killed/banned/wedged.
-	 *    suspend_wait() can return success in this case via its killed/
-	 *    stopped wait condition while suspend_pending is still set, and the
+	 *  - reset_status() is true: the queue was reset/killed/banned/wedged,
+	 *    e.g. banned by the suspend_wait() timeout that got us here.
+	 *    suspend_wait() can return success in this case via its killed or
+	 *    wedged wait condition while suspend_pending is still set, and the
 	 *    queue is being torn down anyway, so its state is resolved by
-	 *    teardown rather than by a resume here.
+	 *    teardown rather than by a resume here. Check it before the wait
+	 *    too, so such a queue is not waited for again; or
+	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
+	 *    and triggers cleanup, so the queue is being torn down.
 	 * In either case leave the queue marked suspended.
 	 *
 	 * Use the *blocking* (uninterruptible) wait here: the queues resumed on
@@ -313,6 +315,9 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
 		if (!READ_ONCE(q->lr.suspended))
 			continue;
 
+		if (q->ops->reset_status(q))
+			continue;
+
 		if (q->ops->suspend_wait_blocking(q) || q->ops->reset_status(q))
 			continue;
 
-- 
2.43.0


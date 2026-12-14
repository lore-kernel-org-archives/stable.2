Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248086;
	b=Fg5HY/zV3lgWg7guEMlwaX2fEfU85iNrNe74TGpIcqQSs8OG3OOpcsEsgvTxmpUxhaaK
	 0BWdNMSP3YrmWMZkb6k9NFK1/Psyp4YASVV3Ut4lG3gUihe34i/SXoLHSzF1fLO9waPWP
	 76uFu1JXi8TqasXt18kTLUC+bZCJ/Q7JmUbyYANrGE7KeK+lTqhB5IGZdt9T1zTZqFsey
	 iBY4ynA1/T3+R5A0ntiSn1EbFJzoi5VYC3GXcDkl0O2n0RCr2VLDH8l5H+8XTVa+U9CcI
	 DBgvV4MtZ6HKkXGNqpPyx3M+xxxcxFMsaPNUBHeV+m7wpCVWzzBzvxy4fM602KCe0sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248086;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/L+9RS1cSv6ZRLqdtea4AZAEPMQfMJej2tWImSOiYz4=;
	b=QXixooqBDMqvApSttcWN/mTdX9rlKu9RWvPiiZ5ULaENJrMTcfHGoao9cg67byqmeuuk
	 Y8mjLsthT/0dCnTs04esvNYTpUMwRQ1ZeCiv3tgX3Jpq6q7fYHWN1auDxiNuz42M0YK4h
	 NzVyn6/rr5b4joiPjvd3Ly/FYLDBWVQ7XCz4zZ2XhLRqqRFJcRV04tzOC5KzvPT5h9bxw
	 UMlH6M6n/QfKbphyQAhgf1emUg4urAt5UE1lN35fDc348AcX0+LAGQgGhPi+bPBmiuFvX
	 JpQFW3RCyOhyoY2Tsspx0D2D+URfnZtpH405OfjCXFp4a2o6wiCj1yDTT1NbHSvtw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FqdgLTnB;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38275606A696
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38275606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FqdgLTnB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797248085; x=1828784085;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/L+9RS1cSv6ZRLqdtea4AZAEPMQfMJej2tWImSOiYz4=;
  b=FqdgLTnBaKg4F5DG5uPp1lAyBiq1iWUiPmaq8/Ohc6++qFZAQ2D/CmNy
   Roe9VEFyhkdkkBROhPWl8T5WtIGWKRIz2vM+NmX/2FNoS1E2GEcerWzSP
   T6udx2TMqwS+t+zht4r6kYzOYC3p0ExzPmWcYB03o87/xdLbe7amagiaM
   skmkmdo1xC3L0aFU7I7i4/oGY3BFEO7uOOy0s58mKXkxokFcmfiXP0Rb7
   3opO4mMIv/SWzb+lni2NHIld430tysgo1GKU+N1WPQkoj7+rgQpJV3N5N
   A2r2cS5mrCmdH4GPqp/e9+5gXEvh7TLeR6L7XRExz+GW+83LiZ+BXFdR7
   A==;
X-CSE-ConnectionGUID: SFhXkKcLTaWCY9S4JDRphQ==
X-CSE-MsgGUID: 54NfV51cQX2h/uu1IJ8+IQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6288565"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6288565"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:34:44 -0800
X-CSE-ConnectionGUID: mWBA3HXGQsOl/NjV1MRX3g==
X-CSE-MsgGUID: 1saOikIwTZK1B++i6CHrTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16372237"
Received: from cyp05.fm.intel.com ([10.36.55.41])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 03:34:44 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] drm/xe/guc: Drop a stale SUSPEND when the reset walk completes a suspend
Date: Mon, 14 Dec 2026 03:34:35 -0800
Message-ID: <77f3cc3edadc2ed43d2e6ce33f2683ee73e9fefe.1797239233.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797239233.git.shuicheng.lin@intel.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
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

When the GT reset walk completes a pending suspend, guc_exec_queue_stop()
leaves its SUSPEND message queued. If the queue is resumed and suspended
again before that message is processed, the next suspend finds the slot
still busy:

  Assertion `added` failed!
  WARNING: ... at __guc_exec_queue_suspend

and after the restart the stale SUSPEND and RESUME run in the wrong
order, re-enabling a queue that should be suspended.

Drop the SUSPEND message, and any RESUME queued ahead of it, when the
walk completes the suspend. Keep a RESUME if the queue has been resumed
since, which can happen while a suspend wait still ends early on a
stopped GuC, so that it enables the queue again after the restart.

The stale message dates back to the initial driver, where the next
suspend re-added the still queued SUSPEND and corrupted the message list.
Since commit d79fdaef2b55 ("drm/xe: Allow suspend / resume to be safely
called multiple times") that suspend is dropped instead, and commit
3c316b09072c ("drm/xe/guc: Add suspend refcount to exec queue ops")
turned it into the assert above.

v2:
- Keep the RESUME if the queue has already been resumed again, which
  can happen without the next patch (Sashiko)

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 731189c5fcf7..b2188eebe523 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2328,6 +2328,24 @@ static bool guc_exec_queue_try_add_msg(struct xe_exec_queue *q,
 	return true;
 }
 
+/*
+ * Remove @msg from the message queue if it is queued. Returns true if the
+ * caller must drop the runtime PM reference the message held, after releasing
+ * msg_lock.
+ */
+static bool guc_exec_queue_cancel_msg_locked(struct xe_exec_queue *q,
+					     struct xe_sched_msg *msg)
+{
+	lockdep_assert_held(&q->guc->sched.msg_lock);
+
+	if (list_empty(&msg->link))
+		return false;
+
+	list_del_init(&msg->link);
+
+	return msg->opcode & MSG_PM_REF;
+}
+
 #define STATIC_MSG_CLEANUP	0
 #define STATIC_MSG_SUSPEND	1
 #define STATIC_MSG_RESUME	2
@@ -2791,6 +2809,7 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched = &q->guc->sched;
 	bool do_destroy = false;
+	int put_pm = 0;
 
 	/* Stop scheduling + flush any DRM scheduler operations */
 	xe_sched_submission_stop(sched);
@@ -2802,10 +2821,29 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 	}
 	xe_sched_msg_lock(sched);
 	if (q->guc->suspend_pending) {
+		/*
+		 * The suspend is completed here, so drop its SUSPEND message if
+		 * it has not been processed yet. Left queued, it would keep its
+		 * slot busy for the next suspend after a resume.
+		 *
+		 * While the queue is still suspended, a RESUME can only be
+		 * queued ahead of the SUSPEND, so drop it too, or it would
+		 * re-enable the queue after the restart. Once the queue has
+		 * been resumed since, e.g. because a suspend wait ended early
+		 * or the queue was killed, keep the RESUME, so that it enables
+		 * the queue again.
+		 */
+		put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+							   STATIC_MSG_SUSPEND);
+		if (q->guc->suspend_count)
+			put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+								   STATIC_MSG_RESUME);
 		set_exec_queue_suspended(q);
 		suspend_fence_signal(q);
 	}
 	xe_sched_msg_unlock(sched);
+	while (put_pm--)
+		xe_pm_runtime_put(guc_to_xe(guc));
 	atomic_and(EXEC_QUEUE_STATE_WEDGED | EXEC_QUEUE_STATE_BANNED |
 		   EXEC_QUEUE_STATE_KILLED | EXEC_QUEUE_STATE_DESTROYED |
 		   EXEC_QUEUE_STATE_SUSPENDED,
-- 
2.43.0


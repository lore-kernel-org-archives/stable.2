Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234487;
	b=sfPLYJNglIRsnLQ6/4n9uHB3ZVEuPeJgN/kTdOxs1P+NDwvagUSX0Z48SDuMZ81CwIh7
	 B+GUvhHegvnc95DPUYhgkAXtCcC3ytfvgI39NBumBlyNy45avdKmUfTZr8r46wApypsxM
	 jSMKH71MH8+oZ+Emy8OR9o6PegPE6FZ2/AJ4bBodj0IBog8z1uea/AW8puCinqugmjvPL
	 5hXDR1YlgH2csyYGJ0hvwnTctcnuOphenatb/geEjFkC4j2ZTckQ5hkJyaKD4sdRJ+F9E
	 qQFrlKh01wvsDn2r5ClUATRTIRbwg+X9LvgznLX4tD519rM1DvzlYwMMVhMS8ThDgww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234487;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w/kJiGXW3ElvkOJ3NqlJhWHtysOd5MjxxAx+fQS6G94=;
	b=TMqIja8GJ3FWJHPM8Epo5jNifFNnZbgw4DgJMFVg2RqOVbeD38EMhCJvSs0+95cPDGaE
	 z2JQjtRyX4ZILIwBBjjq2dR/rh0buT2DWMhUA9lQKcS+bL4sVFLhH1Yj2HH/ombeuBxpt
	 2GKXpaDxar2/1D3st2GjbOdhEhQma1+JPbym32zTPgSNQCteR8qN4ynWRElWQR5G3s8zK
	 VEU/RbXLQvZdLkfp4y3S28cW4kq3V7wBKCfQi8GjkuVlGqnzyJU9JDsK4PpMdYtMnwFct
	 yZ2J37ASSyHTB6UJG2lrkZN72LKtVi0Bb2HVkEmXPNS4QNF89bb5U70t/jzoPU+s/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="mjJL/BzF";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEB4606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEEB4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjJL/BzF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797234486; x=1828770486;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lXuaSDwPNBBASQ7zflSu26yRVNl74cb9+aoHu5b767I=;
  b=mjJL/BzFh2gLAkpJM0IlPlPqzshrxkCla5anqxoql8YYevkBx2pe3G9+
   H9VbitFfv4uvkt2PB3J0mqKPn/KKIL5R1vtARuVq3OjrDbty6LIEhFZUK
   Cs46TxA8kD2miYNkd5LUsPmZybhR6vTR5wK7jfF0NA7BPiZGITUHLgbbC
   wRj9ymUdniN9MxfFcqVnmNhTtEwGD17HTls/cDJhw+JHSMmD/oYrzbSZy
   BRKfhubdXplZJw1T9JukpmYAT6QRR3SXAi6182Sr9rM1rla8Nxf36iiLU
   V0YLKsZwzV06uTwSnKDOZYayWnUpXY2ECZ4k3S42ELIgpyDvDumVpqccm
   A==;
X-CSE-ConnectionGUID: N3RQEYx7T9mx4vpEy6EEhw==
X-CSE-MsgGUID: oNykCImTS1eOzJIFFSNyDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="567463"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="567463"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:06 -0800
X-CSE-ConnectionGUID: 4wLR9FK8QlmZ4EEnUXLqbQ==
X-CSE-MsgGUID: vgvFhRZYSweuIHX2KyhQxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16312705"
Received: from cyp05.fm.intel.com ([10.36.55.41])
  by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 23:48:06 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] drm/xe/guc: Drop a stale SUSPEND when the reset walk completes a suspend
Date: Sun, 13 Dec 2026 23:47:27 -0800
Message-ID: <ff84b046d828a4a1f8660132c88eefe630f9a0d7.1797228394.git.shuicheng.lin@intel.com>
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

When the GT reset walk completes a pending suspend, guc_exec_queue_stop()
leaves its SUSPEND message queued. If the queue is resumed and suspended
again before that message is processed, the next suspend finds the slot
still busy:

  Assertion `added` failed!
  WARNING: ... at __guc_exec_queue_suspend

and after the restart the stale SUSPEND and RESUME run in the wrong
order, re-enabling a queue that should be suspended.

Drop the SUSPEND message, and any RESUME queued ahead of it, when the
walk completes the suspend.

The stale message dates back to the initial driver, where the next
suspend re-added the still queued SUSPEND and corrupted the message list.
Since commit d79fdaef2b55 ("drm/xe: Allow suspend / resume to be safely
called multiple times") that suspend is dropped instead, and commit
3c316b09072c ("drm/xe/guc: Add suspend refcount to exec queue ops")
turned it into the assert above.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 731189c5fcf7..b384948d842f 100644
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
@@ -2802,10 +2821,24 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 	}
 	xe_sched_msg_lock(sched);
 	if (q->guc->suspend_pending) {
+		/*
+		 * The suspend is completed here, so drop its SUSPEND message if
+		 * it has not been processed yet, and any RESUME, which unless
+		 * the queue is killed, banned or wedged can only be queued ahead
+		 * of it. Left queued, the SUSPEND would keep its slot busy for
+		 * the next suspend after a resume, and the RESUME would
+		 * re-enable the queue after the restart while it is suspended.
+		 */
+		put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+							   STATIC_MSG_SUSPEND);
+		put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+							   STATIC_MSG_RESUME);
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


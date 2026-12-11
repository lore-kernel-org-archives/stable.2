Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003978;
	b=J17P+7U/ICfQt16lbE2wstbHOYuIxeSMAG8oCix219VYa6mWkEMkDuHO0C5/QgGlUzIT
	 XyrvnB2+RMuJ7w2AeIBryVKvm+9FhS63Vrm0BZca8cBJKJ6ozCR13geboJICWsWT3Ogvu
	 sz5c4Q1BL4OWKwxdo0uMC+U65mhRwBShy1anfG8JVKiO6V4Joei42ch9KG3jIAUnZEAmb
	 XhPSymb9zZrStAsB2LVc5r5lYcISXb7LU3/FD3hCeGfpGfUfZjqGi6uoVF3NgIrsfK/B/
	 lP+qAC/q4oVdJ/7TF+SBwH/T3Yrr6onvWpX1tCFb6WdZyy8ZKYYusnlgtPpx7xsWskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003978;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qYcyJ/g7BrqAVz76MDL9S4z9ZH91plMF8V93tk8tJtQ=;
	b=i0iK9NG7GTpwD6tzwC8iA8zG8Z63MUeyjhhGgSVTBExo9HA1A9kHEOIm2I3BVzUyK2pb
	 JyQgP6VKUA0bBs4dQlXdgOus9xQh0JmTRUpCK682Y0LX3F/q2fsAIijYFxIzshZETBiqN
	 7LwmqCr+u/aHoOa0qMXyUNPWqIV51QTqRbZghD8aC1uCQtyY+C4ivb9jZnYvWgsW3Vi5k
	 pSjD12IdT4vgp/e394mxvsckDCOsr6JVRiucuacFt6aPKgs7iVsBbjqFUiSkovvNM7Ii/
	 VXynSVpLdZX3WgQLjozwpBJV+hdK5dKpOWUwg0jo34MP8666ZTh/dzcngSQszE3LSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N1sE4i+3;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AC6606A32E;
	Fri, 11 Dec 2026 15:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N1sE4i+3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003978; x=1828539978;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qYcyJ/g7BrqAVz76MDL9S4z9ZH91plMF8V93tk8tJtQ=;
  b=N1sE4i+300S2A+UAajZaDRYQqsF7SGZ6BgJjXKrb9WasElntzt0y2Gll
   8aSsgFzWK+qfdSof7q56FIx9R2WPuW657xcxJUbJv/zOfoQaqwV0C/Qju
   Ml8BOEyK+aIf4VHqfK9ndiURWkStw+Q3qNXocqAhtb5yrJOXj7XMy3oTN
   lM03oeqnQoxkUbPEh5jPFSGWpL3ZkMoWUkusgaxoVSDAuSBDDegJZ/bqY
   be7a51BrsJqaV3dG6QcF24DiUgEOHu82lk9lxRcMFN0mhWdiLz9oC85KJ
   ah5bX87O/pyp3krsfHJlwjLpC1NoUxD0q9bTnrD8NUflqURHq3RT7XFmw
   A==;
X-CSE-ConnectionGUID: P0pQF6mbQC6fI/i23TUOGA==
X-CSE-MsgGUID: OJTy4wNNSeqkortStjdtdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005746"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005746"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:16 -0800
X-CSE-ConnectionGUID: ClHfKgReSi6UpwiVG0ZNmw==
X-CSE-MsgGUID: rtclK7S8SkmlJERIxydpdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009951"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa008.fm.intel.com with ESMTP; 11 Dec 2026 07:27:02 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3 02/10] dmaengine: idxd: detach the user fault workqueue under the event log lock
Date: Fri, 11 Dec 2026 07:21:05 -0800
Message-ID: <20261211152113.597556-3-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152113.597556-1-daniel1.byrne@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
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

The event log walk tests wq->wq and queues fault work on it, and the
drain of a closing context's PASID tests it and drains it, both under
evl->lock. The user driver's remove destroyed the workqueue without that
lock, so a walk could queue on a workqueue being destroyed. The probe's
error path destroyed it without clearing the pointer, so a later drain
found a dangling one. That happens when a context's file stays open
across an unbind, a rebind's probe fails after it created the workqueue,
and the file then closes.

Detach and destroy the workqueue under evl->lock, in one helper that the
remove and the probe error path share, and clear the pointer in both. A
walk or a drain that finds it gone knows that the fault work it would
have waited for has run.

The probe attaches the workqueue and sets the type under the same lock,
so that a walk sees them together.

Fixes: c40bd7d9737b ("dmaengine: idxd: process user page faults for completion record")
Cc: stable@vger.kernel.org # 6.4+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: Reviewed-by from Frank Li added. The comment that this patch extends
is the corrected one of patch 1. No other change.

v2: idxd_user_drv_probe() creates the workqueue into a local and stores
wq->wq and the IDXD_WQT_USER type together under evl->lock, the lock
they are detached under, so that a walk sees the two together; the
message gives the sequence that leaves a drain with the dangling pointer
(a file kept open across an unbind, a rebind whose probe fails after it
created the workqueue, then the close) and no longer says that a walk
finds it; Fixes and Cc: stable tags added.

 drivers/dma/idxd/cdev.c | 42 ++++++++++++++++++++++++++++++++++-------
 drivers/dma/idxd/irq.c  |  5 ++++-
 2 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
index 82b07cf942ef..50cd2e3f342d 100644
--- a/drivers/dma/idxd/cdev.c
+++ b/drivers/dma/idxd/cdev.c
@@ -592,11 +592,33 @@ void idxd_wq_del_cdev(struct idxd_wq *wq)
 	put_device(cdev_dev(idxd_cdev));
 }
 
+/*
+ * The event log walk tests the fault workqueue and queues on it, and the
+ * drain of a closing context's PASID tests it and drains it, both under
+ * the log's lock, which neither the probe nor the remove otherwise takes.
+ * The workqueue is therefore detached and destroyed under that lock. A
+ * walk or a drain that finds it gone knows that its work has run.
+ */
+static void idxd_user_wq_destroy_fault_wq(struct idxd_wq *wq)
+{
+	struct idxd_evl *evl = wq->idxd->evl;
+
+	if (evl)
+		mutex_lock(&evl->lock);
+	wq->type = IDXD_WQT_NONE;
+	destroy_workqueue(wq->wq);
+	wq->wq = NULL;
+	if (evl)
+		mutex_unlock(&evl->lock);
+}
+
 static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
 {
 	struct device *dev = &idxd_dev->conf_dev;
 	struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
 	struct idxd_device *idxd = wq->idxd;
+	struct idxd_evl *evl = idxd->evl;
+	struct workqueue_struct *fwq;
 	int rc;
 
 	if (idxd->state != IDXD_DEV_ENABLED)
@@ -629,13 +651,22 @@ static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
 		goto wq_err;
 	}
 
-	wq->wq = create_workqueue(dev_name(wq_confdev(wq)));
-	if (!wq->wq) {
+	fwq = create_workqueue(dev_name(wq_confdev(wq)));
+	if (!fwq) {
 		rc = -ENOMEM;
 		goto wq_err;
 	}
 
+	/*
+	 * Attached under the lock it is detached under, so that a walk sees
+	 * the workqueue and the type together.
+	 */
+	if (evl)
+		mutex_lock(&evl->lock);
+	wq->wq = fwq;
 	wq->type = IDXD_WQT_USER;
+	if (evl)
+		mutex_unlock(&evl->lock);
 	rc = idxd_drv_enable_wq(wq);
 	if (rc < 0)
 		goto err;
@@ -653,8 +684,7 @@ static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
 err_cdev:
 	idxd_drv_disable_wq(wq);
 err:
-	destroy_workqueue(wq->wq);
-	wq->type = IDXD_WQT_NONE;
+	idxd_user_wq_destroy_fault_wq(wq);
 wq_err:
 	mutex_unlock(&wq->wq_lock);
 	return rc;
@@ -667,9 +697,7 @@ static void idxd_user_drv_remove(struct idxd_dev *idxd_dev)
 	mutex_lock(&wq->wq_lock);
 	idxd_wq_del_cdev(wq);
 	idxd_drv_disable_wq(wq);
-	wq->type = IDXD_WQT_NONE;
-	destroy_workqueue(wq->wq);
-	wq->wq = NULL;
+	idxd_user_wq_destroy_fault_wq(wq);
 	mutex_unlock(&wq->wq_lock);
 }
 
diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
index 7a51b76a6ff0..319257128d6a 100644
--- a/drivers/dma/idxd/irq.c
+++ b/drivers/dma/idxd/irq.c
@@ -338,7 +338,10 @@ static void process_evl_entry(struct idxd_device *idxd,
 			 * PASID xarray, which is populated by cdev opens
 			 * alone. A kernel WQ, or a user WQ whose cdev driver
 			 * is not bound, has no fault workqueue to queue the
-			 * work on. Note it and move on.
+			 * work on. Note it and move on. The user driver
+			 * detaches the workqueue under evl->lock, which this
+			 * walk holds, so the one tested here is the one
+			 * queued on.
 			 */
 			if (!is_idxd_wq_user(wq) || !wq->wq) {
 				dev_warn_ratelimited(dev,
-- 
2.43.0


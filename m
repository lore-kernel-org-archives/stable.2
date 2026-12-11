Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003978;
	b=PX2yBVg69NeQ+HVYj5HQ7EcfEwXmkkO/MilccbzH4RYP+optKMOTKM8YNWWTMm8wiE4Z
	 ky5narUNh6gOlixZM0cTQ9df0vyHPkxa1P+YKs70d87Mu4Sfb6y0NPxJ7bQdQf/JM6hM3
	 bdysEBinYX0kuLRU8CpDnkVp3rxPoj27YS7WrvsO20SZiQJVl6zGMH5OHsqs3a+bEkFJ/
	 1l9G7Y53ARwRtsPu4He6k9VmcGMnrOpGkMmfsvMvm5ab06mQ2oheK5Nzy4WHDQUW9obrL
	 q40TVLCkhHok70/GBFNqQ+UYq+Dbn9CqTmyoAmVRaY/YQyXt92dawro+UV2ha3Wg7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003978;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rAEatnocUzRK11xHzMa1OldaZzDd8vilyMYExff3JyI=;
	b=v+0fHYqkG97xR2LHnQKwIVy0IURlBcL2S2k+F9DLKxDYsNWpIow7YSoBDeEOFObSU8WM
	 dUMAIAjc6cdilL0pEjjq53s3Tcg60HjG+ZfZuQxZ7M2as8mdbONwJgZU0UEABGTQtLg22
	 MQoMAzSuRbAnRjtgmInngjORVm4nuHyL6HH6Jt5ti3ic0Y57CPBhMO+Yi/H++sqtsFHsR
	 l0KCqdEEg9AhFuDiu/1OmGTiNQyxpJjwXCl2mZzFjLp0dD4yQ2iskXcmX7HMF7Tx5GMUV
	 da0kzG0qFe4JKzl3Gn9ggvx1WMD+9g9D/5eG203kcs63o5Pqn+6B31TsJc6KP7TDAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PdswRwMt;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1155A606A336;
	Fri, 11 Dec 2026 15:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1155A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PdswRwMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003978; x=1828539978;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rAEatnocUzRK11xHzMa1OldaZzDd8vilyMYExff3JyI=;
  b=PdswRwMtEEhVvBdCMswwJg503lp8FVme5Gh0XP2I5cnnW9crL9D1F8z5
   u+Qt1ohC1vGRqGZYvGszHEZAyINcw8/JwRsq0NU3hGQvKCiba/Bofif8L
   /E+hMKeY8jojIrxRB5FjhGdlSuTFySuAmVEpYK/t3nOdVg1vc58W7jgBh
   tbgO0cy7uiSEaWkeVkfFK7Ys+d8HhkqIgwxBXo4WE9WjGCf9cMIScbEe3
   h8LmAnjKc89iC/FfafVYrT7XYlrVvCe0RKK0aLJR1Izlr8R4F5ckp3QnW
   bkYN+Ch6IXUskUKW3nHJJ6/FAbOdS23jloJqSqnJ9qyStWrZqxUomKeaD
   w==;
X-CSE-ConnectionGUID: l2GqN/G3RMKXWPEUFgHUqw==
X-CSE-MsgGUID: Btml0G6FRsWny4v6sYHIOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005750"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005750"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:16 -0800
X-CSE-ConnectionGUID: 6uXbec0NTsKqTzdZaJtlMQ==
X-CSE-MsgGUID: SxjjnbThT/uVhLFLmp/StQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009948"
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
Subject: [PATCH v3 01/10] dmaengine: idxd: don't queue EVL fault work for kernel WQs
Date: Fri, 11 Dec 2026 07:21:04 -0800
Message-ID: <20261211152113.597556-2-daniel1.byrne@intel.com>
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

The event log fault path queues work on wq->wq, the workqueue that only
the user (cdev) driver creates for its work queues. A completion record
fault logged for a kernel work queue, a dmaengine or iaa_crypto queue,
finds that pointer NULL and queue_work() dereferences it.

The fault worker only serves user contexts. It copies the completion
record through the PASID xarray that cdev opens populate. On a kernel
work queue there is nothing to do, so log the entry rate-limited and
drop it. Test the queue's type and not the pointer alone, since a user
probe that failed leaves the pointer dangling. The warning names the
queue's type, because the same test drops an entry for a queue whose
user driver was unbound after the entry was logged, and for a queue
retyped to user while disabled.

Fixes: c40bd7d9737b ("dmaengine: idxd: process user page faults for completion record")
Cc: stable@vger.kernel.org # 6.4+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: the comment in process_evl_entry() is corrected after a local review
of v3. It said that a user queue whose driver is not bound has no user
contexts. Files that are open keep theirs. It now says that such a queue
has no fault workqueue. The code is unchanged. Frank's Reviewed-by is
from v2, before this change, and is kept.

v2: the test is unchanged. The warning no longer says "kernel wq" and
prints the queue's type, since the same test also drops the record of a
user queue whose cdev driver is not bound; the comment says so, and the
message adds a queue retyped to user while disabled. The wq declaration
moves to the top of the block.

 drivers/dma/idxd/irq.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
index 6a25e1fd0e62..7a51b76a6ff0 100644
--- a/drivers/dma/idxd/irq.c
+++ b/drivers/dma/idxd/irq.c
@@ -322,6 +322,7 @@ static void process_evl_entry(struct idxd_device *idxd,
 
 		if (status == DSA_COMP_CRA_XLAT || status == DSA_COMP_DRAIN_EVL ||
 		    status == DSA_COMP_BATCH_EVL_ERR) {
+			struct idxd_wq *wq = idxd->wqs[entry_head->wq_idx];
 			struct idxd_evl_fault *fault;
 			int ent_size = evl_ent_size(idxd);
 
@@ -331,10 +332,23 @@ static void process_evl_entry(struct idxd_device *idxd,
 			if (!entry_head->rcr && status == DSA_COMP_DRAIN_EVL)
 				return;
 
+			/*
+			 * The fault worker only does user-context work,
+			 * copying the completion record through the wq's
+			 * PASID xarray, which is populated by cdev opens
+			 * alone. A kernel WQ, or a user WQ whose cdev driver
+			 * is not bound, has no fault workqueue to queue the
+			 * work on. Note it and move on.
+			 */
+			if (!is_idxd_wq_user(wq) || !wq->wq) {
+				dev_warn_ratelimited(dev,
+						     "EVL fault on wq %d with no user fault workqueue (type %u), status %#x\n",
+						     wq->id, wq->type, status);
+				return;
+			}
+
 			fault = kmem_cache_alloc(idxd->evl_cache, GFP_ATOMIC);
 			if (fault) {
-				struct idxd_wq *wq = idxd->wqs[entry_head->wq_idx];
-
 				fault->wq = wq;
 				fault->status = status;
 				memcpy(&fault->entry, entry_head, ent_size);
-- 
2.43.0


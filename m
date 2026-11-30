Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068422;
	b=dT1ISOF6wL/L34cbsF2YGusKeyrASa91tqjRtOP78qzZr5hGM8dfBzZ5Ar2dyHP9xu6g
	 RnxWym/kohJwpD3BJe7EA0g0gYUcDEy2Ja+zTm1xGz1P42V4yYULum/I32j4MdUc3QgOU
	 zg7ri4UCG85MqbQ5YZLzXYLVGhCm51Qo0gO8hkzV2bIkdtvF0ioBIUUb7xj3qhoQQJYXq
	 cISqhXOm9b+1vGUZvtR89abB2zPmR7hdrgzpUpG9X+iR55rAVrwW6+HsFrZFZn4YjnpXL
	 gsex4wB8IMkB/S+oXKkl0e84SNVvFF09cK+6h2GRRFaMa1XfNnNCImAeJfXcX2xdH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wHNV53qm5DWzut+7fVSW/NdbteiL2Ak4fOuxchI00Hg=;
	b=PO0s/QWbi/+tviWHQLRMXLfuCFl2Zg2mMTLlnL5COehiPO/e1mc/IXvO9oMLOOYdbp1E
	 htdrti09HRvG76DOUtC0QEn3ie6skKYUnRgONYeSbObIwoHuFx/L8rO0IoXP2gLhNtOT1
	 Vqe8eqVkNpkTd3xXu9HFTObYEjzqJj+JKYkTsqn+uL3mqGbHtg10MB6enVwZEKnc0t9OW
	 stinY54pU6NgdmuMKCTMt4jdeN8N7DlL3NIeb///MQSVzalMInRuIUewv/QUGbiskflxd
	 dVWoS8NE/X9xOhpB0Ag7u2x5O/iQrz9Mp2FbXoXYY15NSw2XsHXCo/PKOrcB3beDa0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SJuUrE41;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429F4606A32A;
	Mon, 30 Nov 2026 19:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429F4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SJuUrE41
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068423; x=1827604423;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wHNV53qm5DWzut+7fVSW/NdbteiL2Ak4fOuxchI00Hg=;
  b=SJuUrE41xy2FgRQlOj5oAKCAB3ibAAxV98AM8ddcxFkU30RhLC974Piu
   JfAGF5eN/UVAFey+JyB9vxobEWhkqWM5IAFFWV27hrV8jn0GT6MY+GmIt
   YVM2SNaZmcwp3gmBgAmrC8AH/6YCSi3a/6yeWLbFcHTLa+CWyzAo0UitX
   oJ5zAEdXQd2S+v3JlBPsMK+y+p/QVvy3Ccky41u3ZW2inAYRB/7lHX711
   OUa9eP03Kga/JidF3Zo2OtAgKzdHUSguN8a6WgOxD6BJnqBwbN6iWny9J
   zNRSQODrrmddvQjsxYXw/aqNE/aqvGofthgz7LPmnlE67vgR54CYnVs6a
   A==;
X-CSE-ConnectionGUID: HWqAvF47Q6yU4/39ct8CGA==
X-CSE-MsgGUID: KZub55SuRfWgQgC2z6MLCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4805752"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4805752"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:53:40 -0800
X-CSE-ConnectionGUID: 834sLWZTQx+m1dSPLRVqxA==
X-CSE-MsgGUID: kAxcAMMnRXeQsal/+1tuwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13036611"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 11:53:40 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 01/10] dmaengine: idxd: don't queue EVL fault work for kernel WQs
Date: Mon, 30 Nov 2026 11:47:12 -0800
Message-ID: <20261130194721.1900266-2-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130194721.1900266-1-daniel1.byrne@intel.com>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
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
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v2: the test is unchanged. The warning no longer says "kernel wq" and
prints the queue's type, since the same test also drops the record of a
user queue whose cdev driver is not bound; the comment says so, and the
message adds a queue retyped to user while disabled. The wq declaration
moves to the top of the block.

 drivers/dma/idxd/irq.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
index 6a25e1fd0e62..7ae73bb39548 100644
--- a/drivers/dma/idxd/irq.c
+++ b/drivers/dma/idxd/irq.c
@@ -322,6 +322,7 @@ static void process_evl_entry(struct idxd_device *idxd,
 
 		if (status == DSA_COMP_CRA_XLAT || status == DSA_COMP_DRAIN_EVL ||
 		    status == DSA_COMP_BATCH_EVL_ERR) {
+			struct idxd_wq *wq = idxd->wqs[entry_head->wq_idx];
 			struct idxd_evl_fault *fault;
 			int ent_size = evl_ent_size(idxd);
 
@@ -331,10 +332,24 @@ static void process_evl_entry(struct idxd_device *idxd,
 			if (!entry_head->rcr && status == DSA_COMP_DRAIN_EVL)
 				return;
 
+			/*
+			 * The fault worker only does user-context work,
+			 * copying the completion record through the wq's
+			 * PASID xarray, which is populated by cdev opens
+			 * alone. A kernel WQ, or a user WQ whose cdev driver
+			 * is not bound, has no cdev workqueue and no user
+			 * contexts, so queueing could only warn and drop the
+			 * record. Note it and move on.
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


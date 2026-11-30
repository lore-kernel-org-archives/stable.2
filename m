Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068422;
	b=dwo/1GjeaHgnyPLsHeSwTMg4XwxtC5q/pFm2O2iSqfUjg/lOvBv6xk6WIDt6r22h23Xn
	 oOvLXkB/+hDzQwfKpzMz+1dEx4pEpKpJlzJv6Wts0u1cLkOo/WiH+SWfX3kxwUg91Jyfw
	 RSl86m32mqXAUmqPqHww9z6mpXATVpdJZFvNwgIT9kW2itL+MDYis9M2wfKfsYhUULsxz
	 YROyviA6aDqMh36sbJN4zoIbCnW2B50NKnK20FZOotfa4QLzTShuu7Bt/YvMfJEmNsK9Q
	 d6q/NvhMHV7f1D899GSzGP5DzWkQ6tQJXz57anoAooU60ig85ZjKkB+UNszx7s1vGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fbGLck1jaB7nLyUy8fIa5++AvaQ00fbbwe4UnmRKfTo=;
	b=Ri0hFg+gUNAU2VmOCkvwbTxAjxjEFIOQAIAXweht3tQTb5akI5wh2mIKc0e1rQ3++JH2
	 ikueelmULTav7Ck48bCyachCxXQQGTKlhcthHNsYl0MMqQuH9mVHVLmre9ASJRJA1tsLz
	 Z6DagQ56IQnTj+jh+FjOQF04jHtuOj/WqP9gZUeFGX65+VIRTe7fww/e09cjWsgemigBA
	 G+zGdGiJCgDH1SnfFjAWnzdrvQAdRZ4GtV2Zm4+fNsfdCSxJ2YRUkppaGH+sTSPlFSCWc
	 5hl5egpsv4ewAL2ZjO1pOcgGGVPCzIUr+VRXxaBwXBwlTZWQHJhlON0ohZSxY1sYWAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mWCHuNNg;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEDA606A32F;
	Mon, 30 Nov 2026 19:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FEDA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mWCHuNNg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068423; x=1827604423;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=fbGLck1jaB7nLyUy8fIa5++AvaQ00fbbwe4UnmRKfTo=;
  b=mWCHuNNgioy9lNs75PrHZ71kemxAK5x8yP7eg0vtd6l/Ch4zVkKS+O9O
   Ale7vHVjdQpAaCDyvpU1dXimyL7sMwtAzlchW2hLJ9BPqK965CLkE2cfj
   9538OFzcQstoN7aabjW44A7Rs+rtzorsyQ356X6dJtDrNEhFV19dTuJXF
   xJOBEGCm8bWvTSphE61AZhL7ttzLDeWqCavoDH63Qo1CSXmgVeqwREgO8
   qYiXFS9vwj5m2kdmuz4j8DqQmvOSGi43AfquzMLq+n63dLDtirKCii6Qv
   c24WxD4ssAOQ0NQbMtjv8VEsNDRYPnB9xld5XP87pkAq4LNCkj28tJ1/x
   g==;
X-CSE-ConnectionGUID: 7YDBUcthR0yycr87G/8CMg==
X-CSE-MsgGUID: ylz32N/uSfaCZcYV74txKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4805761"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4805761"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:53:40 -0800
X-CSE-ConnectionGUID: moZHnrbfSa+s7qRr7PXJ3g==
X-CSE-MsgGUID: DrdGmDipTW2pOQFid4gtNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13036617"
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
Subject: [PATCH v2 03/10] dmaengine: idxd: free the event log fault item when no record is copied
Date: Mon, 30 Nov 2026 11:47:14 -0800
Message-ID: <20261130194721.1900266-4-daniel1.byrne@intel.com>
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

idxd_evl_fault_work() returns without freeing the fault object when a
batch event log error entry has no completion record to copy, because
the batch descriptor did not request one and no earlier fault in the
batch failed its copy. That is the only path where the worker has
nothing to do, and the only free of the object is at the end of the
function, so one evl_cache object the size of an event log entry leaks
per such entry. A user of the work queue drives it at submission rate,
and kmem_cache_destroy() complains about the live objects when the
device is unbound.

Free the object on that path too.

Fixes: 2442b7473ad0 ("dmaengine: idxd: process batch descriptor completion record faults")
Cc: stable@vger.kernel.org # 6.4+
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
New in v2.

 drivers/dma/idxd/irq.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
index 65f3e389113c..9210a8a148fa 100644
--- a/drivers/dma/idxd/irq.c
+++ b/drivers/dma/idxd/irq.c
@@ -264,7 +264,7 @@ static void idxd_evl_fault_work(struct work_struct *work)
 	}
 
 	if (copy_size == 0)
-		return;
+		goto out;
 
 	/*
 	 * Copy completion record to fault_addr in user address space
@@ -305,6 +305,7 @@ static void idxd_evl_fault_work(struct work_struct *work)
 		break;
 	}
 
+out:
 	kmem_cache_free(idxd->evl_cache, fault);
 }
 
-- 
2.43.0


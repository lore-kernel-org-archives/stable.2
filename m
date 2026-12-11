Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003977;
	b=gcr/WSoYBevS23H4Ukv8kl3f2Hky2a20NUhITwXLbiOJTTB+y87mqn8XPL++U9+1pHlX
	 XAoiFP2edlQWbfbV87d25BtwfJ0VelT7UNWvWXj/lJ0eXfG06UwqpF7/Qz6n7V+uaNJXP
	 o2NP/UhIX+Swm/pBMuH+QLCm8qMUETfBWv/78vGC9ySQeeP+7a+eNRQLwZd3yUJgcG5QC
	 JU5qQhYNF8R4TLzyWiotwEYXlJfZfHmJfnY6nzDsk3YTqVHj9JoMlXBB3AWr3UH8Jvkbi
	 pfOOjbV0R5ZzpRt4MyOI00dDWRwvOXEnQA6VgEFMBm9iEC3Zl7VRMEZg4DtmXGU1qug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wUUeDVbnkZOT2EKD3NXlSwrxLzeCeBz0CNyRegF1+ho=;
	b=oNLAUtpr96dl9vPt8okRdjxO0+RnfmsI2+73sUfhBxUghqCmq5EG/8oEdr35yBJKb7cA
	 ZaVKwnBwjC1Nd+vhU0g3DsJmQfFM9FIdQWZwlKql4nlke9pptM9+5B59S0wNdIRBoX/jc
	 zF0PfowkMHOieEqNf6a9FYbS0zpjwUvG3SJKVsg88CaHW6BXM27zpq2tSOTwPOF03fQwB
	 nRxe0E2vkK3CJ+ICI6KzWALRyTnUVjchvkRDzlS02bowP27ghOIOEF2AUFs0Em/eWLxrA
	 2/6Pp3D0aMp9OWgJINxJtowzqIMVU4QBzAOaj/y33i/uuYQ2nUwCoGs8oFUZQxnnjQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SKmHlh1M;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C314606A327;
	Fri, 11 Dec 2026 15:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C314606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SKmHlh1M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003978; x=1828539978;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wUUeDVbnkZOT2EKD3NXlSwrxLzeCeBz0CNyRegF1+ho=;
  b=SKmHlh1MP+mmSnA8E6sA5TQi+TInZfH1R/HnvrqVTVYYo6jXurMi+Svu
   nFcRsPdrz3uw+dB6JxFvJ4nquahc/dn4/wb4f2QC0NQXqHxn9yY1S6hSB
   1yy+WQbq7gEIsHv+4Q9+CLejLY4jZ4s3U6fnsWbWShyxXZ9DjROsr0U2t
   czK01hLbE41X4tc/Op2L9fsGcxUaWJjUZzlyCNiSDHh5R+9opO2Xeo2A+
   Rc5pXDIQsxuu1Dk4sQ+M0sNntVBEgFhTVJkJwZCZFBvKhkjyKCZmt9sva
   8WS2Bp0NP3cEjINzJv+FVYSaPvUFvb4pG7wfWhAhHTE+/ecZpSI/uoQXg
   g==;
X-CSE-ConnectionGUID: zZoelZVaRiah1VjHK1FPvg==
X-CSE-MsgGUID: xdvvPOTqSI6UwwFRcwgCYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005740"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005740"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:16 -0800
X-CSE-ConnectionGUID: iAAdQ1C0TlWqaYiKYMcfPw==
X-CSE-MsgGUID: cIhjwjYBQZGYzBXWulexYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009952"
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
Subject: [PATCH v3 03/10] dmaengine: idxd: free the event log fault item when no record is copied
Date: Fri, 11 Dec 2026 07:21:06 -0800
Message-ID: <20261211152113.597556-4-daniel1.byrne@intel.com>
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: Reviewed-by from Frank Li added. No other change.

New in v2.

 drivers/dma/idxd/irq.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
index 319257128d6a..5658840d804d 100644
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


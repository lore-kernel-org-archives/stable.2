Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971858;
	b=XImPlaX7VjFEf19bhr5TnbS2zKTfhvQ4EMLB7X+0M4jE+j4Of5if3P6i0C4z6KA273go
	 BqFs78HkTuwxISyrLEjAhrzcWFLYkgWlAgbBkuGPExIjBtezcvrGhvDby4mCnY24JG8y9
	 RMk2VhRVZvwlgjnrTAXLHKi3oi9D8SUwFF1SScy/yjTBoLkqvvbaQkMZxvIdkAVwYhpTv
	 IIsvCyrkbDoDrHj/RGtkYAIpsxo9aP1ap4h0A683Jg7HE7mMbRKotU+yaCrXxLU9NhDZr
	 N+c999VGagglb0dN+kEOst3JMB9bcbypa0Rg4jerYaOGahY6BFtZ1h/lun5mL7cubiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971858;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OaeXX71dLyd7d0zvN03c71VmOe+Z/YrHyvhAo1/EkqE=;
	b=F35lPlSx6LGnSDT9kP2tiojEa3LsgbInV/b/h1eCrBZg/ernU19EA4mcxX7ncgdy3kAh
	 VSdYis5r2VSig26zeR0DNBCP6GuokiH9evxxEbalKcKVIYjXj8ZxSYuUy4IuoNr0IvpHv
	 C1wGZZPEUs5bAaNDK6mp9xtTKG4I3fHC+Uu0BCjIufd6benEkSJ0opPRIoB1tJC5+1NX3
	 TxjwaeoksdjyEk6C4M8/VXefT4l5hSAfwsnHaTowbn5PKziXb6fuWg4hd51OkCiSblKa1
	 C+NRom8QgYOu+NC52Ok+w2Mpn3ha4ExamaxGfNNdSYrJ6R6434QTcrnX3r/PrdccotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QlUGWTOe;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CFE60A2602
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CFE60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QlUGWTOe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971858; x=1828507858;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=OaeXX71dLyd7d0zvN03c71VmOe+Z/YrHyvhAo1/EkqE=;
  b=QlUGWTOeF5cLg7LEAYcSQbs3lGA6ika5+2JLecTkrKhtK1DGsHGcwU3y
   8gK6UF9VyDQd8DZrUQkvzS6oRAGKHBMQ7Y7yQBxij6kEI8qE5Hyabaj/3
   qlwFABk1UmJmaQVuQaCQJoLP/uZVE96JvCNMiytyRvQQKDOT/C0ePqfIG
   QYfv9sdcRJ2ExRqbl/ooTVmcCQXxfXJv5wDfVOOtpgovaMDYeODC+QrUf
   Myy+xmMrV8S7h1fSAIMHj+vd+Sog0B/S46rNCIJgTcECesPCOgB1p03iP
   EuZukkwN9emWMvXE6NLzejCkQvaFGXliVqTAW1zowWzyT9EQMOyZ5X69U
   g==;
X-CSE-ConnectionGUID: iLFsZUScTdKKa7MatdeDNg==
X-CSE-MsgGUID: p2yHH4g+S6yYIpYS/vCUdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912835"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912835"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:54 -0800
X-CSE-ConnectionGUID: 6l+3GURBQLaOsSudmxNjkA==
X-CSE-MsgGUID: mdW0FzZiQjq+/NPC9L2gMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347267"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:53 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v8 21/29] drm/xe: Lock the bo in xe_bo_dma_unmap_pinned()
Date: Thu, 10 Dec 2026 22:50:34 -0800
Message-Id: <20261211065042.961733-22-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211065042.961733-1-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xe_bo_apply_to_pinned() drops xe->pinned.lock before invoking the
callback with only a bo reference held. Unlike the other pinned
callbacks, xe_bo_dma_unmap_pinned() does not take the bo's dma-resv lock,
so on device removal it can race with an importer unpinning an exported
bo (xe_bo_unpin_external()) followed by an eviction that unmaps the same
tt, resulting in a double DMA unmap and sg table free. The imported-bo
branch also calls dma_buf_unmap_sgt(), which asserts that the dma-resv
lock is held.

Take the bo lock around the unmap.

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 2505d40cdd4c..29d24727e57b 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2689,8 +2689,15 @@ int xe_bo_restore_pinned(struct xe_bo *bo)
 int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 {
 	struct ttm_buffer_object *ttm_bo = &bo->ttm;
-	struct ttm_tt *tt = ttm_bo->ttm;
+	struct ttm_tt *tt;
 
+	/*
+	 * The caller only holds a reference: without the lock, a concurrent
+	 * unpin followed by eviction or destruction may unmap, or free, the
+	 * same tt.
+	 */
+	xe_bo_lock(bo, false);
+	tt = ttm_bo->ttm;
 	if (tt) {
 		struct xe_ttm_tt *xe_tt = container_of(tt, typeof(*xe_tt), ttm);
 
@@ -2705,6 +2712,7 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 				       &xe_tt->ttm);
 		}
 	}
+	xe_bo_unlock(bo);
 
 	return 0;
 }
-- 
2.34.1


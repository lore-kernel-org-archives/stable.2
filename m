Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399883;
	b=TSz2lCCaoJ0DpaSrgtZjF6oR2WYdKqmemAddaLQdsR3RVZ7dD9LzIcYEGo6qZkfLuOSp
	 1VtTXELQt7QPjWR5ugeksFGW1NG4ZI7AFOPAW01/Iduz09PkIhQVgTMDg1gU9j/2DXIXB
	 HqzpyKtH/VoIru4+843v5NJa+tRoWvB+NW5fFFDm8pImMxkmzHBhU67GSc+AsRh6ovHrj
	 sWqsmPW3xRR6jN3vJNLtO8c8xgd6tvQBM2Tv3MH1Dxpl3bqSEWp045X6bWdCB1mK+kU9K
	 loXuxyRXLJ/SDG0dzOlEAly0IFoFFv+/Ahr1sTxBH3hcMiqkfJAeX0cBRsbBm5fngjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399883;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zQpntKkRWgSZ2vbdhW9bDXk9m1ECRF2UMlhIJgyNuvo=;
	b=RMOFOi9Pn/v1L/sEuOHlW19tG0bwcfJe2HasZaNcBcF5S5jAPIfQvd+n9CzZeXOd65gK
	 EnruDZJNiBmMWb7hNKAE+I0jKwLw4jljl51yOmSpf7XFYsU4UH+R37lkLL3wgOrRm7BlY
	 TM3Ni7YbuorurC5FXGH0EW+GF5FhEPPw04rNB3UbIlPGmHwInSqKgmffyjfBf5doMimiG
	 R7+2xmf4zvOAyZajH4OWMRH/o+ocG5IYNa2xOcHL5EZDCF2koSUVdsxeS6pVY/MdHM3kR
	 CnQiDns3f3Q5/66a55Mbude729roEJJFB5tTbiQPZTOwdInu2nWFrRva2Vq/C24FhPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqjSYBO0;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641BE60A2635
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641BE60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqjSYBO0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797399883; x=1828935883;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zQpntKkRWgSZ2vbdhW9bDXk9m1ECRF2UMlhIJgyNuvo=;
  b=XqjSYBO0FsY2wX8BDCOn9PKxmlHSzDtRDclHORZdkqxFMB6wBm+s/es+
   3It6Epe/b4g3uBpKC2ThOKR6ruqMuy5MFl9Tr6eJRZH3Bz3TjSke6DBJ/
   georxKkzE5QRDRAl7sAw5lCihuXrkitj1gvTzaGTlvqGtUjYR0mDtib1C
   Kgve1ewvtBwTQ14crxjOuZMLAB24JPdpBSjWAqVJUwWBRk5RyGv1oVasB
   W8yItbfk9VPn66zUB7TJk0Meg5Q1coDJYH7ab41AbcyJxySBfuf6mB0g5
   q/K5QsB/h57ySsKXd7mzXxHq8e+3iLT/VqTS0x1zqoxnBkCr34TEkjVhZ
   Q==;
X-CSE-ConnectionGUID: fRsPI5g5Slu1Di5x3GmMOg==
X-CSE-MsgGUID: XYXLU8xBSFe+YBXeMIMZew==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354609"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354609"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: ghPVlndwR7WIOBj0nm1i4A==
X-CSE-MsgGUID: qFbD4sB6Q9aFAzk0Qcjy0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17339240"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:37 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v9 21/29] drm/xe: Lock the bo in xe_bo_dma_unmap_pinned()
Date: Tue, 15 Dec 2026 21:44:21 -0800
Message-Id: <20261216054429.1443990-22-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216054429.1443990-1-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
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
index 892e995b0e54..5226fdf22f6b 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2734,8 +2734,15 @@ int xe_bo_restore_pinned(struct xe_bo *bo)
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
 
@@ -2750,6 +2757,7 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 				       &xe_tt->ttm);
 		}
 	}
+	xe_bo_unlock(bo);
 
 	return 0;
 }
-- 
2.34.1


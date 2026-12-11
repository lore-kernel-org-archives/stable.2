Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954261;
	b=bfaVGSYJgIHXnXqCdfqsDDfZb9jRiy8v7QkYo1jeC8a6SV6MJsfLulAVlfw8x4042L5o
	 KdVX1IhgKmZ7JuhtwWFIX+Ikr3nPY6TjVtxwOzuLBp+elB/pioAbyNM7IIxPZ7XilpaIK
	 hRs1mUbhloPmudXquWDDXAAHUwnjKKssYsV4VFZD19w2BKdLaz9PkjQMxz5gQ8Al+GJMX
	 VbZTxHG16ZoCGFTF44S0AhTGaIsuoE3nWdJQpQ1tKfnukGa6I7ALOzrm/6vOZT7C8Pq53
	 GhG/WGsA9vtsCqB0ruhwuGnBhT9q55gsAFGig//FsI8yJFqG+USmTay1pQS19qQGFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ne3v4B6AwNWQTiwjjMitGaIoUq6CP8hIppu72YImczE=;
	b=Q29SGh5ZbqnkY3IYfJAfMY66jE1LBqzQnf8ckR8a3DspGcT33s7/ziC70AfWeGaJobdH
	 T61A+qxiM1iR/4mCAf+AYFSPT7Ky+pbawpUJ/c2TQ9s6exAF+rCbapgc+CPZKwN+2sGbs
	 JRNzgTt70wVhKuZQN8cZoa2vWPLlyTpIfYpVxVQaCip10Yv9j92BXRwiMonqMNFPC60qR
	 Phab7wx25FqwPphrfjteRlfNul2YiS4u1wXEBTd5jEj0wB4EIYbTurvAPKV2WWOzZdtIX
	 4249XTTyu3syiSsCXM0226gYgOnKgVtdkeMjiGcvcXji24Zd/pYUURvKX5l30Xa8ZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BsntEyIP;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E1860A263D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E1860A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BsntEyIP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954262; x=1828490262;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ne3v4B6AwNWQTiwjjMitGaIoUq6CP8hIppu72YImczE=;
  b=BsntEyIP3ngHOXeFQQh5ONm/iUmjfwYjCWUtaQ5IG7ZooGtu6h/zrVUh
   epEoDhSmyLTXMCpjWeL2fyWmtqVUVKk+8K7jJeMpq/YTcptLxsVnPoglZ
   V9OcTfdNhkxssu7pgI/xsPUlJDLNDgf/FGcEGz3cBabQxhBygpkZDhqjX
   Qy4lOH7+7/fJvdUeOmPDkiDjwfS+eaY5hAsoFLKJdu/vGd3okV+khH1ID
   huetMMC4OWfSc4UyqiNWSCGuBmyJWzO2F56tqjvgTyCLcC2FsbbmuqHxV
   qXj1TqXBJo1zhuNHcJEd/XjM5IEbDjCKAOZpyaTDgCwVTtN1qJdlvtEgB
   w==;
X-CSE-ConnectionGUID: IKfdxSVPSzSKu1npihX0Hw==
X-CSE-MsgGUID: u7iydO3fSSutokUSkx99FA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958265"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958265"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:38 -0800
X-CSE-ConnectionGUID: LAxv+q34TWC/o5xbVpqIoA==
X-CSE-MsgGUID: 6d/oipJvQduiY41WLlEn9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228858"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:35 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 22/30] drm/xe: Lock the bo in xe_bo_dma_unmap_pinned()
Date: Thu, 10 Dec 2026 17:57:20 -0800
Message-Id: <20261211015728.724000-23-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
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
index 5b7bb9f2c3fe..eb6eaadb02a8 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2654,8 +2654,15 @@ int xe_bo_restore_pinned(struct xe_bo *bo)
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
 
@@ -2670,6 +2677,7 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 				       &xe_tt->ttm);
 		}
 	}
+	xe_bo_unlock(bo);
 
 	return 0;
 }
-- 
2.34.1


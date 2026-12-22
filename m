Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945423;
	b=QU/k4V8xgOOX76KXHi3+edJis+zYbx9wLtODRZrJe/t37V6h5I5xepunQW6mwhiokuQl
	 fh8TcEjQeRTesb6rlv3VRHwoTSPiupOxrxg3MCrDR9d9MXRTPpvBtJMEOUKcUHPPbsJQk
	 8dvQm9U9WIXB1byavOdoCI197mkj9fdnMGW5SsZgnWmr7palGNV0SEIkRAmhivg5ZZpHh
	 anIVxMd/3Awk9bGwC4/JDi6EpU85xOUHrW40pIc1AJplo0kWWGHZFqgjPM7/KrYb1YhUz
	 eooMAkVKDPnYAEsnZEG8SBXrEOR0CxUekFfmjxEx4odO0QZjreKa+uYDHJgjJzALBAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TimZYeWQ4Dt3vB953GMuh3tupM8WqEj/8BOlfwZj4AY=;
	b=Eme/h/JUjg/pkkAUJ4uHqXZ0uFTzzljupZpFrS9e61OmsqdU1RsLebwsSjfN5z7xAEKF
	 tVUC7VEGx06XEZiuYtk9npqKmh/jGt9WAXBZuxyXmigBjsFDcEwWWJd9aOrDo/pqBnGcW
	 L4TSXqKavWNUltxDnCSlkPXoAcfoEwZXXX6DasPxdO85c7CpU8CEuVL3r44Ivmu5grkiw
	 hok8aC8xSgfI6zmHWJqD05Q4yOjNBk1bi3knfkOT6W+mmW3gEU3ZHHcF0NPRh7lPRtY1N
	 GlE972tHWZn0zOsCkynTaSID4WhqLUg2n7EndOJms/9yRPrroG2a71aDiy+2fViyBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TSDT3jmR;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A00606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TSDT3jmR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797945423; x=1829481423;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TimZYeWQ4Dt3vB953GMuh3tupM8WqEj/8BOlfwZj4AY=;
  b=TSDT3jmRFdlWBSYkBI97/YPiCxmqwvqRdsEh7P9iDij+uHuciNSwd6MN
   ZiQDpjQlIETQr22834lPyo2imIM884qqvqOqMb3JHGNnwd3zUhm3pXmMa
   ANBS6jVCbLWrnk9U6V85RpIqGpsN0y8PLX9ZCmidjihjKCqaG4HKdc96g
   vVfNzmzGLan9I4+EFzZbS7b//LhgXA67d0dycFI0i2yVIv2wRsIdE8EhC
   xEQ3fWkgybSFktnkiJEqR5eOXRs7RxXfltIcB/Jl5rFau3MU+tjIiLnON
   Cqs3neqoGuNU3YtCHPZxdxEkvmBUDufAImwaU+oV2ZRhD36MTeGQRgc/o
   g==;
X-CSE-ConnectionGUID: FG8ktjQcS3Cond5gSaVf+A==
X-CSE-MsgGUID: Da5mIbhARr6Avxipm61HpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7055074"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7055074"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:17:02 -0800
X-CSE-ConnectionGUID: v4kOpa/LS4OGCVuvyjH8SQ==
X-CSE-MsgGUID: Tw+u+Dj/TbWcHxJWT8b2Ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20992917"
Received: from abityuts-desk1.ger.corp.intel.com (HELO fedora) ([10.245.244.55])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:17:00 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v3 1/7] drm/ttm: Don't mark backed-up shmem folios accessed
Date: Tue, 22 Dec 2026 14:16:27 +0100
Message-ID: <20261222131633.187645-2-thomas.hellstrom@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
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

ttm_backup_backup_folio() unconditionally called folio_mark_accessed()
on the freshly populated shmem folio before copying the BO's data into
it. This path is only reached from a shrinker, i.e. precisely when the
system has already decided it needs memory back, and the whole point
of backing a page up into shmem is to let core mm reclaim it through
the normal swap/writeback path instead of keeping it pinned as TTM
memory.

Marking the folio accessed works against that: it sets the referenced
bit / promotes the folio on the LRU, so a later reclaim scan gives it
a second chance (or skips it) instead of reclaiming it on sight. This
is actively counter-productive even when the writeback backup flag is
set to synchronously flush the folio's content via shmem_write_folio():
writeback only clears the dirty bit, it does not free the page, so an
accessed folio just sits there, clean and resident, protected from the
very reclaim pass it was written back for.

Drop the folio_mark_accessed() call so these folios decay through
normal LRU aging and become immediate reclaim candidates once written
back (or once picked up by the system's own asynchronous laundering),
instead of being artificially kept warm.

v3:
- Add Fixes: and Cc: stable. (Sashiko)

Fixes: e7b5d23e5d47 ("drm/ttm: Provide a shmem backup implementation")
Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: dri-devel@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.15+
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
---
 drivers/gpu/drm/ttm/ttm_backup.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/gpu/drm/ttm/ttm_backup.c b/drivers/gpu/drm/ttm/ttm_backup.c
index 0c2d53a13b2a..9589067ad8cf 100644
--- a/drivers/gpu/drm/ttm/ttm_backup.c
+++ b/drivers/gpu/drm/ttm/ttm_backup.c
@@ -149,7 +149,6 @@ ttm_backup_backup_folio(struct file *backup, struct folio *folio,
 		to_nr = min_t(int, nr_pages - i,
 			      folio_next_index(to_folio) - (idx + i));
 
-		folio_mark_accessed(to_folio);
 		folio_lock(to_folio);
 		folio_mark_dirty(to_folio);
 
-- 
2.56.1


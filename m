Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234486;
	b=W8sC/3wf8Wa9w5t0aeGMV2mavaD4DHIW6HDT6mUUwUW73r/xD5H/jD7uxK4uhVxOGDZF
	 6MJAvxvoXNod1NWmi9KYQZYQot6ZFCA7vG67EDzQ9cr0cZRDHdq1m0v0peX8kYwdt7ly+
	 xoY+YfLH2PqBciLMzrlMXi8A3lEb+huCR0iqwe2OoxVKlYOdhVJ7HzZUW97ZMO4JHCHg5
	 ExacSmsjV/dasAvSQ35KeIEZ8ZCyaxwXYPoTESTpLo1+sbW1YXxSfPsiYOv4T+TBm15y4
	 Y9RNPVRcDKGSu2TJ80tQGJuEzrxd2n0HKpD+HsvhCbCibHLtoMb4uIdBwQf7pzL5g/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234486;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qhprQ6MLdM+ZxUZ5uME3/h6r5LJ6ZkPs1X0AKSgNXzY=;
	b=dkJIt86WaR86Cuz1XxOJtEp9NsLvzfonLgmJvtRo9bGvhpNl4gLmRwQDZA0yCU8EGBVb
	 k9vFvNzF59UcTqFRoN6//hVTOkxhevKyJ6bDnFwjpfBQPP2mUCKoaCUrYD1m+vFWXiF06
	 n7u41xp7/MEIrunTxUdZ522p4hp+ki1oO1RLcPW5GINzCzE90iTy85cD0pgnGiDCBnjYH
	 X8wp/31she0nGAfU41wL2L1KdX5XX6s9LsxM2wlKDjyO2qv5GY/KibJvCXIDl5ToODJzN
	 QUlWTzlH/OckrWJH3KLB4sOG3YaeWBe/stpcJ+jZ6SoljH4ioA7aTimTdOP/9SHJqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OsSVNX8u;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62252606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62252606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OsSVNX8u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797234485; x=1828770485;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E+RUxVmwZQZE9eVpJvAYOl2UxYnZ5I4WRpmYvBuBeB0=;
  b=OsSVNX8uu+Q2s74OVipfuIw+WAt8qKTuiHiC3b59snqfEDASAOUEH1kT
   UeO8rTrHdM1TAtxaHCq7KwXMccUoWIEpGimNOob12dGQhVQJuqxIfGHml
   nnMcuRzlYIdmJJzPWtLknI/D8cnjqq0htZtMBq5lUJQc5CgORurodwS7v
   8SXno5DYynr5mdvH+b04BL8ICzbsWn/OTUEheubiOy/nvf+mD78G9848+
   ojDHCWxG67puF6ICzosEzbi8234WW5wigaYGaGETuKF10DsGO4bFak8Z4
   RdofHC0+OzUyTJ3zy0hKHrLOT4XOnNN3I29EW+FZ1Cd4/7gyo5PENbDrL
   A==;
X-CSE-ConnectionGUID: kaBZ8Zl6RTar9yHTuH9H9A==
X-CSE-MsgGUID: g5QLcMl/SYSkKmBRIUYAYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="567462"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="567462"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:04 -0800
X-CSE-ConnectionGUID: EJDduQ2hQCSs1fiP0e8N+w==
X-CSE-MsgGUID: KRZRPMb9RYOjQ62UAjThPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16312701"
Received: from cyp05.fm.intel.com ([10.36.55.41])
  by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 23:48:05 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] drm/xe/guc: Don't spin in the VF suspend wait when a signal is pending
Date: Sun, 13 Dec 2026 23:47:26 -0800
Message-ID: <71d0e7d61975e3529fee1efd5e824af365a99028.1797228394.git.shuicheng.lin@intel.com>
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

On a VF, the interruptible suspend wait retries whenever the wait
condition is still false, to catch vf_recovery() changing around RESFIX
DONE. That includes the wait being interrupted: with a signal pending,
wait_event_interruptible_timeout() returns -ERESTARTSYS at once, so the
wait spins until the suspend completes instead of returning to user
space.

Only retry when the wait returned with time left.

Fixes: a4dae94aad6a ("drm/xe/vf: Wakeup in GuC backend on VF post migration recovery")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..731189c5fcf7 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2616,7 +2616,7 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 
 	if (!ret)
 		return -ETIME;
-	else if (!blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
+	else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
 		/* Corner case on RESFIX DONE where vf_recovery() changes */
 		goto retry;
 
-- 
2.43.0


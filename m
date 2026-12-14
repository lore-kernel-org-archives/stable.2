Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248085;
	b=PzGqYByS8NBg1kER3cYlB3h0nH4VsX2GRE8x6xejSBNIvdYqaEU50fO1OW9OO0OzR8BE
	 oxac7hYZ8J7m3BfJLW3DLM7BvjdNUa34LUqOjiluuv9cF7hNQusUj8g4MXLWtpQ+fo3Yf
	 kTsOa+YSVAIOp1br977OpsxlInhI2QwiGXEwJr0LragUYEUavp5oi5A1ckK6z7TZHbvNM
	 EYaJRWwYHFWeug2pyMNLwq+k2Y8q6W13lbXN2J0q6AS91nt2h3OaKlwbEsgtzlaPTqbRv
	 I2epl0b9GzOfrCjKzdjzEvvW8Ce4UaB1w27wrcidGEZBxIhMCCKwQ32X/8jIescIM4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248085;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qhprQ6MLdM+ZxUZ5uME3/h6r5LJ6ZkPs1X0AKSgNXzY=;
	b=JCGXbNM1CSfZD2X40aF33Bry3QYhb9cMLoOouEdZSM1yX9XTaAwVocCxF7r8w7qZq+tK
	 NQ06Yjn8cbrNMKlOfYSm18FW72Qu4cYnZBKHG6dsIX8H5sdAiEvoBD95JmCms9V5M2SrK
	 0lOZzwnMZjybBFTT6HCpM2IPYxb7l4rcdFXHOXO5TS77GyaLjbQlmFiXBwL7RW8D+SCf3
	 5LHPwgLpydLKjzO58iuuM2OjBDamKnOwXZxj1rxJ3ZoMCb8V8BDscmId4YvtPtWGvTLKw
	 mKNwqOZelqkNbyuLYhX7BU98A2lm0Et5kT1hMiKEpVAZCUXszNlwDf5LSqCcdXu2CrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="W/A/GQjA";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD76A606A68F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD76A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W/A/GQjA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797248083; x=1828784083;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qhprQ6MLdM+ZxUZ5uME3/h6r5LJ6ZkPs1X0AKSgNXzY=;
  b=W/A/GQjAiq8BVj8byZEEggBLNfddI3IN6MSEzNngDKSZUmrBKJI5j4vz
   0byNMnMzNyMKWe4S9/Awnp0qEVDLK/hV2b5kMdKLyzM/jodkpCXjmqXjh
   KCn8XwK9F9utR/WRplEd30xpmJNWCtwIVKkaLWRORkTyOg07AyYq7+Eub
   gfmQbxCVqc9s8TNXfhh8XXJGhVY/LzjEV0iVHXvG5/5Iyon7uRkuiUsqc
   zx87xD5fZ5TiCyFyA9X2FarswNYhJzwMTPZIqAb0EsZB1B337Mor63YAu
   eG83ugJDaEAjrKSjNksbeJ4WhSNkBKTBZGbPoTyVZdWnImfaU8GoCuOFY
   A==;
X-CSE-ConnectionGUID: x67XM4BuReWSAKbuEksBGw==
X-CSE-MsgGUID: dg6la7LWRG6estXhEfJ/lQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6288564"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6288564"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:34:43 -0800
X-CSE-ConnectionGUID: EGperGXRRim7meR4HZ6zNg==
X-CSE-MsgGUID: s0My15adTEypHwbKRIk5hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16372234"
Received: from cyp05.fm.intel.com ([10.36.55.41])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 03:34:43 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/xe/guc: Don't spin in the VF suspend wait when a signal is pending
Date: Mon, 14 Dec 2026 03:34:34 -0800
Message-ID: <71d0e7d61975e3529fee1efd5e824af365a99028.1797239233.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797239233.git.shuicheng.lin@intel.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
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


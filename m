Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910667;
	b=j95iDorDBV8TmqHAtbvDylQJT6KQ8WD+5dAytTlxmy5lORrZsmuOjrcM6xesUueOr1R4
	 2/uyk7x5cM21DyLGDTDmYfK17pwmnKWnmVHeVUokm/t/h7879D0Cr7jJDitmGZXCFe9ON
	 Uu659msBposEF9L57AdK/NAEae7Txxk8PbG0BEl+VqmbSK2Rvhv0VXqYXgy9Znorhq+wN
	 U1b+4oeZ8n+cz0iHDgRRRtsR0NoKIna3EKmraiWZ/Are82CzmJuvm4X2b6Q2o8ujk4bLX
	 jhIvKW6pxK80i9M7SMWXAT012V9I6B8yyn8GyCDcaack6W3yEBSXJHUtYYxUG83A8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G0ekFmv8FQo0Vn6hLhe76sxXTY9IiqHRqKLd1JsDU34=;
	b=wO2LGJmn64bcoz/ju5SFgdvhiMbGt78y6lpKQ7VdWek0SgG6JlpWLUgaBWdhHpPwnYED
	 sVdrn7siK3I+bFeblsPR5hEa8MFdGPIFncHdQyY/jhI3bRZeXOvAG0NCMuoKPjICef60K
	 CtPmzEFkrvyji+7fILTqJ7ApRE+75fpfOaplTqp/bxNa118f7baIAAcUJqwQQZQb7IPcY
	 HIuqYGU6Bhnb05GZ71vbOchIRPeiJRIaDDMzW2G+7+lCT+bV6j5RLBmxYNeSNPVPvxX+c
	 ITQVkWDrbHh1kgf0YE7hVymTlLUA/zqUwdXY74Eaaeb/1mzwZltpE3OJb3Z7rjgsU5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=daXJRHNW;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5BB606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C5BB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=daXJRHNW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796910667; x=1828446667;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=G0ekFmv8FQo0Vn6hLhe76sxXTY9IiqHRqKLd1JsDU34=;
  b=daXJRHNWo+wy0mHdAD0Ct5lZrxm1K2eoElEzW/xXZ3OMeVAHtjLu00SQ
   WePpBkox18iqbZMPigHPGRHvXP7m3aOkv6phWGN+dEp39dj23srKLM7P0
   H0nIFhF2fJhtZc737dvBbjy1PsB1blTzn/vbh/RGxpTsmPvvZUHx5dyNU
   B8pRK328QBwGnOFhL65gcjac+aAsIkI2duZc1gAYJ5CPbBwiPynDutnKE
   m9KT0SlSspLiICL2I19QnIs0pwUH8VvM++e6Ku98lTBhQQ5TtMwKXrmN6
   IYE6v4PDwx/zALMLRXPmHgQRQMqa+CI8rmlslV92XuxPaW5IeuVFRdEc+
   g==;
X-CSE-ConnectionGUID: xEbmUPH7SZ2KCJa2DTx6AA==
X-CSE-MsgGUID: LlWuWdLXRPuhVnTAXkIMAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5781308"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5781308"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:51:07 -0800
X-CSE-ConnectionGUID: Ps38Lr+JTbyxm6uDsLRRBQ==
X-CSE-MsgGUID: TpUEZZw5TdOyOIJFndoPYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16115062"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 05:51:05 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>,
	Ramesh Babu B <ramesh.babu.b@intel.com>,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	anshuman.gupta@intel.com,
	badal.nilawar@intel.com,
	stable@vger.kernel.org
Subject: [PATCH v1 2/2] drm/xe/i2c: Fix teardown race condition in xe_i2c_remove
Date: Thu, 10 Dec 2026 14:50:58 +0100
Message-ID: <20261210135058.977642-3-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
References: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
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

When tearing down the I2C module, it is possible for a
late-firing hardware interrupt to trigger and run a handler
concurrently with the exit sequence in xe_amc_exit(). This
results in a use-after-free condition on AMC structures.

Fix this race condition by performing the teardown in a
strict, safe order:
1. Turn off I2C interrupts at the hardware level with
   xe_i2c_irq_reset().
2. Wait for any in-flight interrupt handlers to complete
   execution using xe_irq_synchronize_irq().
3. Safely tear down and free the AMC structures via
   xe_amc_exit().

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e2bb2e7e-d158-4981-a226-338921893668
Fixes: f43fa4b8522b ("drm/xe/i2c: Fix the interrupt handling")
Cc: stable@vger.kernel.org
Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_i2c.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_i2c.c b/drivers/gpu/drm/xe/xe_i2c.c
index 27784636b7b78..ad84497fb6c29 100644
--- a/drivers/gpu/drm/xe/xe_i2c.c
+++ b/drivers/gpu/drm/xe/xe_i2c.c
@@ -31,6 +31,7 @@
 #include "xe_amc.h"
 #include "xe_device.h"
 #include "xe_i2c.h"
+#include "xe_irq.h"
 #include "xe_mmio.h"
 #include "xe_sriov.h"
 #include "xe_survivability_mode.h"
@@ -322,6 +323,7 @@ static void xe_i2c_remove(void *data)
 	unsigned int i;
 
 	xe_i2c_irq_reset(xe);
+	xe_irq_synchronize_irq(xe);
 	xe_amc_exit(i2c);
 
 	/* Stop the notifier from arming the client work before teardown. */
-- 
2.50.1


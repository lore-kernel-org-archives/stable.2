Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068423;
	b=JvrN79gajHV5vaNpCOsJpAkeb9ZeuZkfoSAZO+/7sBzaoUQl7Nd4Rk52bSHtJbTWTCvr
	 PEDekfreM1SrXG8ST+9t8dlYIFoPIoyhsWG0Vy56ALzwSmkiRjL7bk3e76rZNimqNxPqn
	 r6V+xMhzI0+sPSQWN90/RYN/+sC3l10k8o27mqFrFXuPu06rtXFz4c6uw1i2ozV0R+YiT
	 LONwAfCRa1O9E7BWYyOW4SPKfp6H7Q9OweJTZ/Ok8fO8VtjOyYNslz2I7q6nzXkTirigC
	 pWFjMOTFrnWlvRSpYrk4x8ucgdJzDZqfBoR10MrkKkdR3ZIxHrZgYx55kvwGVlCFdQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jERYkMjCSk+osMFe2begcqcQL3/zRlXAZqUEfP/aCjs=;
	b=hkKkrmABuEYklPBwYBWeUx8XnXIJgl1ShEllH0F7rakQmseNrSpr+TEt91OGL72hAuJX
	 hVWxQLhZ04LcpS1+FG1WMJa4W0v6xMSZ9sb93UhAZO0oWpwNnDqjlxZEShAHnahVBBRU0
	 5beE9mTE4OxnH+XFYsApLcaVq1+HdICC5soA7YW5dzbz+jBRNeqPT+350OHfAepAca8UE
	 httdJOetPmQL+HCelh9OheBT0eHR6r/4A5mG941sB7BKWhhh+EeZ+3HHN+KaS0wcmyyzq
	 FV/F8SekJv1Q3GfPpIIUeVx+vqimwrIVvoauiMBtA5Xb2+lhl4R7NREelVrhmfknhsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IR2nL17H;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8461F606A691;
	Mon, 30 Nov 2026 19:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8461F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IR2nL17H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068424; x=1827604424;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jERYkMjCSk+osMFe2begcqcQL3/zRlXAZqUEfP/aCjs=;
  b=IR2nL17Hdn88IajcLevunuRRlvp5xq4tEgmrvCTF4A8Bv4VMtLxKdAx2
   i42QtDEzPr7Q1fDudaZ+Vs1VOn7zM0x+bQ4Jp7PQZGcWGESS9Gaxwekbc
   f2de4FMc+FFaFRf2oeRDarLUj6oC4xGpkFGWeTew42iBikxsKzlK4Z77q
   hp8mqQ5KLGbZtoUoSZLnCFLhYrcslatsnDT8skcly0foHABc3r2o+U8MY
   goVy3Z5rff0UTEFvRiEJP3a5tc8SC3fJ7JbOi0NWaC5vu7XCT6+Gnn/Gd
   6OYYOCOCiSrV9LYNQhU2PteYAi2PVqrlvkNyRc4mRPiSjtpCUGCGsFdYr
   g==;
X-CSE-ConnectionGUID: cjNt6XHdT6y5KIXBZ3uZOA==
X-CSE-MsgGUID: OQt+US2vR6up9Mz6SZY5vQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4805771"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4805771"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:53:41 -0800
X-CSE-ConnectionGUID: 0xhMO02kTiGruvSo6peYxA==
X-CSE-MsgGUID: ogU940+0T9eah5ELJKbyQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13036626"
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
Subject: [PATCH v2 06/10] dmaengine: idxd: read GENCFG before clearing the event log enable
Date: Mon, 30 Nov 2026 11:47:17 -0800
Message-ID: <20261130194721.1900266-7-daniel1.byrne@intel.com>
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

idxd_device_evl_free() clears the event log enable in a GENCFG value it
never read. The other 31 bits it writes back are whatever the stack
held, whereas the setup path and the GENCTRL update three lines below
read the register first. Every unbind of the device driver, and both of
its probe error paths, therefore program an arbitrary read buffer limit
and arbitrary reserved bits. The limit is rewritten on the next enable
only when one was configured, so with the default of none the arbitrary
one stays in effect until the next device reset. The read was dropped
with the evl_en test on the remove path when the log's memory leak was
fixed.

Read the register before changing the bit.

Fixes: ee66bc295783 ("dmaengine: idxd: Fix leaking event log memory")
Cc: stable@vger.kernel.org # 7.0+
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
New in v2.

 drivers/dma/idxd/device.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
index 131138483b87..83665f7d8d6f 100644
--- a/drivers/dma/idxd/device.c
+++ b/drivers/dma/idxd/device.c
@@ -835,6 +835,7 @@ static void idxd_device_evl_free(struct idxd_device *idxd)
 		return;
 
 	mutex_lock(&evl->lock);
+	gencfg.bits = ioread32(idxd->reg_base + IDXD_GENCFG_OFFSET);
 	gencfg.evl_en = 0;
 	iowrite32(gencfg.bits, idxd->reg_base + IDXD_GENCFG_OFFSET);
 
-- 
2.43.0


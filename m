Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003979;
	b=SmWIBEaDf8kgHHJsdkJpgi5iacuG0XgCtsmjWFOEJlfIiCW/B1h8+O+J4RnBi5U+Ze20
	 d7PlKohSwMc719AgyedBjBKamG+/VDvmzaddJUK3aTh/N+2KnsZb7qqKwL1UlIa+P5Qk4
	 jxLvyM8yWU1A7Vd5Br4VugeKRtrCP2id96GQJmWacPH+k2NXxzB5ObaenVyBRwjV8NxGj
	 WC6K4iJh1ZI/a3oYkfGPSfTUOixOkRyY6omUYN9T3oDfOZjALbX80XRgSCvFzL6ZzTIik
	 t7vAcIhmo6AlWTZKkJWwuJm6ROtwS4zNFtGjKY2c9zt9WTxQ4LRhZYyLRuU6vbGNfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Pu2oainG9xGbh3a7zmz3GmhsPrGnfpj4nByzXcrAFA=;
	b=YC4Ux19dIwoAkfi9wimdbA7WhzXtgGJfGLzg1BO027h0GG9eYCSQEPjbCA+f8XHpTHsQ
	 YCRBrJQ2Qv/mZ6jcoOrFVKYPPt4NJYASf7wEusKBGRjmy0KGdVqap+64smXyWRKky6yOM
	 TTNnFPbD810AZQL7MK2CfpKQBOyW5UYfoR1fHthgfewwLIDG1hLcY9utkgSbgwGLrkpzp
	 7eL/kdTvhNxeLHewMXN731Fk/R3pImvm4aONkq1ju/7pu1hxtmww3nN4SETxrIw3Tgbbu
	 WIiAO5XcIrgvdNbdgunBrzlEDNx9qpWTyTullbMVLWLQfMF1FzPf/CUI/6Fv1r4u/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FeOUbwIa;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72D5606A687;
	Fri, 11 Dec 2026 15:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72D5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FeOUbwIa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003979; x=1828539979;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9Pu2oainG9xGbh3a7zmz3GmhsPrGnfpj4nByzXcrAFA=;
  b=FeOUbwIapQCO9x2FZPe3zjeYVXyohTD8J0sCstHePuhAHvHBrF+1AOV6
   J1gp/38CfAGiXh3JZAhxawPZK2quLYL0/zZ2vN8OjOMo419UYHdIcH7YB
   H5Mu832gzlXukl/A+rcYxyoOswdIlu1P3tSgmqkPZoq0zOaG2cEVXGVH2
   PcqKXPyHJy+bLvad1Cm3vIk9+VCd2P+zYslgZ0/R3paBy9394XPOWPsd8
   5Ssc3nIDfEiBuX1OLLCycxEGnLsq0yxru4ivU9JcHj+1tjvFghPBtNgyv
   5/wsOaeOBd1kPhoYCR0X7zWtlQ11mdR/FyzaSC2em6rN+RP50qjizKhMf
   w==;
X-CSE-ConnectionGUID: Of+zVfq6TbC7iBwVWQ3rcg==
X-CSE-MsgGUID: kZfon/86T0e522RT0O327Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005766"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005766"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:17 -0800
X-CSE-ConnectionGUID: 1ZtigKqZSaiFajT/gxtO3Q==
X-CSE-MsgGUID: WH0N3gOHTvi5UcksSAtWcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009954"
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
Subject: [PATCH v3 04/10] dmaengine: idxd: refuse a memcpy longer than the WQ max transfer size
Date: Fri, 11 Dec 2026 07:21:07 -0800
Message-ID: <20261211152113.597556-5-daniel1.byrne@intel.com>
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

idxd_dma_submit_memcpy() checks the length only against the device limit
from GENCAP. Since commit d7aad5550eca ("dmaengine: idxd: add support
for configurable max wq xfer size"), WQCFG is programmed with the work
queue's own max_transfer_size instead, and that is the limit the
hardware enforces. Since commit 92452a72ebdf ("dmaengine: idxd: set
defaults for wq configs"), that limit defaults to 2 MiB.

A copy longer than the work queue's limit is therefore accepted at prep
time and then fails in hardware with DSA_COMP_XFER_ERANGE. A client that
sets only tx->callback cannot see that error, so the copy looks
complete. Also check the work queue's limit, so that prep returns NULL
and the caller can fall back.

On Granite Rapids DSA 2.0 with the default 2 MiB work queue limit and a
device limit of 2 GiB, dmatest with norandom=1 and test_buf_size=4194304
reports a data error for every copy on v7.2. The destination is never
written, yet each copy completes. With this change the same test fails
at prep, and copies of 1 MiB and 2 MiB pass as before.

Fixes: d7aad5550eca ("dmaengine: idxd: add support for configurable max wq xfer size")
Cc: stable@vger.kernel.org # 5.10+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: my Signed-off-by is the last tag (Frank Li). No other change.

v2: code unchanged; Reviewed-by from Frank Li added; the message names
the test device as Granite Rapids DSA 2.0.

 drivers/dma/idxd/dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
index 9937b671f637..c116416e10e5 100644
--- a/drivers/dma/idxd/dma.c
+++ b/drivers/dma/idxd/dma.c
@@ -115,7 +115,8 @@ idxd_dma_submit_memcpy(struct dma_chan *c, dma_addr_t dma_dest,
 	if (wq->state != IDXD_WQ_ENABLED)
 		return NULL;
 
-	if (len > idxd->max_xfer_bytes)
+	/* The work queue's configured limit is what the hardware enforces. */
+	if (len > idxd->max_xfer_bytes || len > wq->max_xfer_bytes)
 		return NULL;
 
 	op_flag_setup(flags, &desc_flags);
-- 
2.43.0


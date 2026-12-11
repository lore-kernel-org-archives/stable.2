Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003980;
	b=t4bS82Y5luNASGBJg27P4Oz05Vj+5bw9ImF2lRw1YWr80HlDy0q/deGpg+zUy6tfIVgl
	 GdUA3DR1Uzfgv912SO9QABwwj6Ks13cnddueP5cgX6QgR3mrPtOOKTsYHnjOHumFVYYa1
	 AXgc4OjgeYABLZ9JKRVZ8i+k8jVqZUAePXEVnk/oo1NP7cXnQhj+WUfvdZeRoXuJZ6T9l
	 Zv6GkoEMeAsUM5tSzk84QnhFQkggPKxxJASmYcNRi7WUwOJyWdUa7BNAN2ViJ/+ESIppQ
	 PzWA/COG5unYLObVqKcsVX3Og0JcarDWBZ2lgSxKfPCc8gHoQk6qY9Rtz76mmfeujVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj3/53HlBWH1ZkWsRn06syxTXbZUtrTyjNksZCl2olk=;
	b=Kr0QBn3I1xyvtO5flpJNpBoKKqDz4H/c+JjrOlVQOSUNa5cmXkK9hQNxNLFbVTAxtYIA
	 QDFc5xfkQkSvIhhM8u/v3UGhz2BAtoZAltIGngv2xpRApDUb9xI27/FJmDQ1YX9dnTh4L
	 0fpJh8GYuv6UYS4eYYHdqS5V6dVBBi6Qy41xgoW0saO/ExzPwrrd2iwLY+BvkuNyzqog5
	 u01Nl/aQXKHyGB0IOJqcHENx9wNiXRBbQrpHB8t7dGsjHMDQi36aPf6PQDcfVpyblXtvd
	 wDzlFenhSEVI54kwYCwzw5ibfsBf1JCwJpVKKjrCsoA3niboVk1YATo6wW/CjVdqISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Y1Lcui/b";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89473606A6AF;
	Fri, 11 Dec 2026 15:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89473606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1Lcui/b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003980; x=1828539980;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cj3/53HlBWH1ZkWsRn06syxTXbZUtrTyjNksZCl2olk=;
  b=Y1Lcui/bm1gsd9U6FPwXLiMu9q9R+KbwA4pZG03ebK7xaHJLQ1ZZlWah
   tdkGAuje9xpn8WKYUqsNLh5Mp+SCxJnvKtdhuchZ1zvjNuek3oF334EEJ
   2AdV6esM8xAr7oHL1ttfM6Z6dw/Ucv0hNyNeffpP90P4B3Wa9R6DFZFRU
   GE1g5ZcuM4Gr3YKVIr2yh3XMq15Hmb15XRURjVCnGuv4dMzHpTNty9eQh
   0PSNLwYu1HU2FIMY2sJEYvWBvBL3zZ6XqOd/4Gtf8f27gBDHmd90YDuFE
   hGSReJGQL6TVRW3jAvt9FJx6mOssVe/sAefw9DAsu+RjM1JhNm64OBPV5
   g==;
X-CSE-ConnectionGUID: 0XNInQi5Q32H5Nsybm6Fzw==
X-CSE-MsgGUID: RjQiKUAqS8e0yJ1kAeTXpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005777"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005777"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:17 -0800
X-CSE-ConnectionGUID: dkjHdzXnTzuO8bzOvIArFw==
X-CSE-MsgGUID: oTlPV7zoSsCADnO5Ck60vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009965"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa008.fm.intel.com with ESMTP; 11 Dec 2026 07:27:04 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 09/10] dmaengine: idxd: free the queue interrupt when the percpu_ref setup fails
Date: Fri, 11 Dec 2026 07:21:12 -0800
Message-ID: <20261211152113.597556-10-daniel1.byrne@intel.com>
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

When idxd_wq_init_percpu_ref() fails, idxd_drv_enable_wq() unwinds
through idxd_wq_free_resources() and then idxd_wq_free_irq(). Since
commit d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is
reset") the first clears the queue's type, and the second returns at
once for a queue whose type is not kernel. The interrupt stays
requested with the queue's interrupt entry as its cookie, and on a
device that uses interrupt handles the handle is not released. The next
enable of the queue fails to request the vector.

Allocate the resources before the interrupt is requested. The unwind
then frees the interrupt first and the resources after it, in the order
of idxd_drv_disable_wq(), and runs straight through its labels. The two
steps do not depend on each other. A failed interrupt request now goes
through idxd_wq_free_resources() as well, which clears the queue's
type. The dmaengine and iaa_crypto probes clear it themselves after
any failed enable, so nothing changes for them.

Fixes: d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is reset")
Cc: stable@vger.kernel.org # 7.0+
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: no goto between the error labels (Frank Li). The resources are
allocated before the interrupt is requested, and the unwind runs
straight through. The error path was run with fail_function at each of
its three steps, see the cover letter.

New in v2.

 drivers/dma/idxd/device.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
index c187ef12a5e9..d56a4671635b 100644
--- a/drivers/dma/idxd/device.c
+++ b/drivers/dma/idxd/device.c
@@ -1508,13 +1508,6 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
 
 	wq->client_count = 0;
 
-	rc = idxd_wq_request_irq(wq);
-	if (rc < 0) {
-		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
-		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
-		goto err_irq;
-	}
-
 	rc = idxd_wq_alloc_resources(wq);
 	if (rc < 0) {
 		idxd->cmd_status = IDXD_SCMD_WQ_RES_ALLOC_ERR;
@@ -1522,6 +1515,13 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
 		goto err_res_alloc;
 	}
 
+	rc = idxd_wq_request_irq(wq);
+	if (rc < 0) {
+		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
+		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
+		goto err_irq;
+	}
+
 	rc = idxd_wq_init_percpu_ref(wq);
 	if (rc < 0) {
 		idxd->cmd_status = IDXD_SCMD_PERCPU_ERR;
@@ -1532,10 +1532,14 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
 	return 0;
 
 err_ref:
-	idxd_wq_free_resources(wq);
-err_res_alloc:
+	/*
+	 * Free the interrupt before the resources. idxd_wq_free_irq() returns
+	 * at once for a queue whose type idxd_wq_free_resources() has cleared.
+	 */
 	idxd_wq_free_irq(wq);
 err_irq:
+	idxd_wq_free_resources(wq);
+err_res_alloc:
 	idxd_wq_unmap_portal(wq);
 err_map_portal:
 	if (idxd_wq_disable(wq, false))
-- 
2.43.0


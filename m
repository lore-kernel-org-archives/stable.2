Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853080;
	b=IArGccS+oUAx/mJ7W2aRdQvpq0Dj3oLUW9yPNhMFYGyOXUwdW92YRw9wJd/aRHf/2yhc
	 i5upsIvaODhqWlHDhKG3r0WcVj5plVWeAO2gPqoH2AUTpvGs7dsLjy7/H4Ql0GJf4eBaB
	 4mJGIspps1OxeQRZPqEep+mmcFaJId4CoZjCzJWPx5E23fSuOLvki05vJtbdG0bO5V+s9
	 eBEHxXvVt7kBM6cNVEkZ6PhFIx1MDmvvuJYclZniHtAYebg63SSDLyhOij5LSzg2IY1Yk
	 1v5NGub1cFXJEF7ofi4Vyb0lH32pdyJxPuhxvyD3WX6Wq/ooNPLHGM3WxHbNLd62esg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853080;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1sJ9A5+/ONVv36G2/ViywGwtngi48vpve4My8wDmftY=;
	b=NHvQCqXo1C20impm0l497A3w5Jgr8gYvd9p4PSXvAO9ZI/vLb0LAtQbf0M/6zvXBsyTY
	 PUUVjr071Jibni+2Os6D7XQSiLNnqDKHt/V7FmyJdo5STE4QvDQlfY/s5gm4njs8QRLPP
	 wd8GGGLAEUGnTBwgsLPqiCs8DhVwK2/ytCCKypUCT4FsA9IDw34tXqJDg3k0nU85gQ/sh
	 /SsLVOjR1iJV28Z42+37NUnzs9JLrKxUdjRdXeARepE2jYRLJ4RHnp/HCiInbKqmydP8C
	 Bfj3C8QV/7p5s9EhobHlV2yTlfF3SydZppx+Qjua01svOwf9MGAOTjrIGU9YlVElH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nUbfkUee;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E69606A31A;
	Mon, 21 Dec 2026 11:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nUbfkUee
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797853071; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1sJ9A5+/ONVv36G2/ViywGwtngi48vpve4My8wDmftY=;
	b=nUbfkUeeFo4+uYDM/eixiwSaGZwMZkyaS+eyKwJwy7IA2j5mu4bC1samPmssJ61QwmcFjc5I/g5C3AjlNjgG35a+iwrJ5j7PzD9xuSohtMliuETkr/LkWvEm8pyv5BtwqokwlicWU3A/OxDIOtMeLclgOGg52M71fUl5PTfdMn8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHrqj3L_1797853056;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHrqj3L_1797853056 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 19:37:50 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	stable@vger.kernel.org
Subject: [PATCH] iommu/amd: Flush the full domain ID space in amd_iommu_flush_tlb_all()
Date: Mon, 21 Dec 2026 19:37:08 +0800
Message-ID: <20261221113708.2727944-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

last_bdf is the largest DeviceID (BDF) of a PCI segment, but DomainIDs
are software-assigned tags from a global IDA. Commit a3cf6ab35751
("iommu/amd: Flush upto last_bdf only") applied this DeviceID bound to
the DomainID loop in amd_iommu_flush_tlb_all(); the DTE and IRT loops
are indexed by DeviceID and remain correct. iommufd can allocate
paging domains attached to no device, so DomainIDs can exceed last_bdf.

On IOMMUs without IASup, amd_iommu_flush_all_caches() falls back to
per-domain invalidation. A kdump kernel reusing the old device table
never disables the IOMMU, so its TLB may hold entries for DomainIDs
above last_bdf that no DTE references (e.g. a crash in detach_device()
between clearing the DTE and flushing the domain). The loop misses
them, and reusing those IDs lets DMA hit stale translations.

Restore the full ID space scan, as before the offending commit. The
sweep runs only on hardware without IASup, once per IOMMU init or
resume; IASup-capable hardware uses a single INVALIDATE_IOMMU_ALL,
and IVRS tables with DEV_ALL entries already set last_bdf to 0xffff.
The DTE and IRT flushes keep the last_bdf bound. Also fix the stale
comment: the function is called during IOMMU initialization and resume.

Fixes: a3cf6ab35751 ("iommu/amd: Flush upto last_bdf only")
Cc: stable@vger.kernel.org
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/iommu.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d..303e056b7bfe 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1536,14 +1536,19 @@ static void amd_iommu_flush_dte_all(struct amd_iommu *iommu)
 
 /*
  * This function uses heavy locking and may disable irqs for some time. But
- * this is no issue because it is only called during resume.
+ * this is no issue because it is only called during IOMMU initialization and
+ * resume.
  */
 static void amd_iommu_flush_tlb_all(struct amd_iommu *iommu)
 {
 	u32 dom_id;
-	u16 last_bdf = iommu->pci_seg->last_bdf;
 
-	for (dom_id = 0; dom_id <= last_bdf; ++dom_id) {
+	/*
+	 * DomainIDs are allocated independently of DeviceIDs, and a kdump
+	 * kernel may inherit stale TLB entries for any DomainID, so the
+	 * entire ID space must be invalidated.
+	 */
+	for (dom_id = 0; dom_id < MAX_DOMAIN_ID; ++dom_id) {
 		struct iommu_cmd cmd;
 		build_inv_iommu_pages(&cmd, 0, U64_MAX,
 				      dom_id, IOMMU_NO_PASID,
-- 
2.43.7


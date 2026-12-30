Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641229;
	b=CXMZf8X1LC6ehMIQqyVYujKUu/P2OIv5x4hhzOlvS3rH1eqcV+u6GwnYpmPS/Izn6mtQ
	 MjimLid1VcoIe3YlK45TTBypxpLxZ2xCroAKevIySwW0NIxsbjnsCPe9wMrcW/lBRiPVA
	 6rUeQWNri6Ned5/yhZAbu6Rw+iH7zTuCIKimPWdODDY+rJE4onuuCqQ2BDPDXMz+W2TIr
	 5hBxC9dmhE6UzbP0zvcIlhQ/48mLIPYdROK57FR/FgtG/U7Wu+RlJFX/ktU1cwpzLXhik
	 rYMEiuMt8F181Rv8MHaz7Y12Cmm3IRL0Jx7Qb/vi2hbT7tEm7S02Dun+sV0iUEXtXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641229;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/taE/wzq3I6DRjuyfzBE8IsWd3uMaPzm5yf56D122j0=;
	b=2oW9vRAAQccaL5haTlWJMV+ZVRawwYpYLnQfMcFmTnj0FWGbTROgsu4xWkzzq9rkLZw1
	 avwP7j3sS/uum8dXPZ467KpYTxLsKxgsSF/7H73zjIJ8STIYjh3LEPeP2PTznlCUVXw4V
	 KQs3hwdSPuGE07LCqnzOhV/wNOrFO/sUqrfYhSB/A1BUy08cWBvcnB2r2r81QEiqAdYv/
	 SIq+GVxNJWu56H3r8L7wO1K1rq5S8+82W4kaXco6FLMHCJY1UEhysHcGQPiTk1yOylF3w
	 ndNUQCDhPxomCX2OnwvXebQ3i8EKC098f+R7AL9q+b1tlNquDhrifv6cHHV6ikF2fYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Dt4S06kF;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668A8606A31F;
	Wed, 30 Dec 2026 14:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Dt4S06kF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798641225; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/taE/wzq3I6DRjuyfzBE8IsWd3uMaPzm5yf56D122j0=;
	b=Dt4S06kF/DO3AW0Cpu+JZW98ZLhe5uhjdsxulDuI5F685mgVWYsD0JEHI98RX84SzHiDg2k6ivdDLo3RU0AD6RQyR5t5acYjV95mAXkdQcXd/ulQX/jMkqpsedl7Fy/aJHs2S2BA9lcbSEEgRZg2X7LNB1CNggxX5HHEgPuQ0Iw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R221e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XJ5ecBk_1798641186;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XJ5ecBk_1798641186 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 22:33:44 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: ankit.soni@amd.com
Cc: guanghuifeng@linux.alibaba.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	robin.murphy@arm.com,
	stable@vger.kernel.org,
	suravee.suthikulpanit@amd.com,
	vasant.hegde@amd.com,
	will@kernel.org,
	Ankit Soni <Ankit.Soni@amd.com>
Subject: [PATCH v2] iommu/amd: Flush the full domain ID space in amd_iommu_flush_tlb_all()
Date: Wed, 30 Dec 2026 22:33:02 +0800
Message-ID: <20261230143302.201532-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <7nijfsiogq5qgyodptea4mfkjfgemehk2l7qafies2t7o74i67@xeyxwnxcqost>
References: <7nijfsiogq5qgyodptea4mfkjfgemehk2l7qafies2t7o74i67@xeyxwnxcqost>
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
are software-assigned 16-bit tags from a global IDA. Commit a3cf6ab35751
("iommu/amd: Flush upto last_bdf only") applied this DeviceID bound to
the DomainID loop in amd_iommu_flush_tlb_all(), and iommufd can allocate
device-less paging domains whose DomainIDs exceed last_bdf.

On IOMMUs without IASup the flush falls back to per-DomainID
invalidation. A kdump kernel reusing the old device table never
disables the IOMMU, so its TLB may hold entries for DomainIDs above
last_bdf that no DTE references (e.g. left by a crash in detach_device()
between clearing the DTE and flushing the domain). Only those IDs are
at risk: the loop still sweeps 0..last_bdf, and INVALIDATE_DEVTAB_ENTRY
does not invalidate translation caches, so orphaned entries survive
until their DomainID is flushed. If the new kernel reuses such an ID
for another domain, device DMA could hit stale translations pointing
to stale physical pages, risking memory corruption or cross-domain
data leakage.

Restore the full ID space scan, as before the offending commit. The
sweep runs only on hardware without IASup, during IOMMU init and
resume; IASup-capable hardware uses a single INVALIDATE_IOMMU_ALL,
and IVRS tables with DEV_ALL entries already set last_bdf to 0xffff.
The DTE and IRT flushes keep the last_bdf bound as they are indexed by
DeviceID. Also fix the stale comment: the function is called during
IOMMU initialization and resume.

Fixes: a3cf6ab35751 ("iommu/amd: Flush upto last_bdf only")
Cc: stable@vger.kernel.org
Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v1 -> v2: commit message only, no functional/code changes.
- Explain why only DomainIDs above last_bdf are at risk: the bounded
  loop still sweeps 0..last_bdf and INVALIDATE_DEVTAB_ENTRY does not
  invalidate translation caches; also describe the pre-fix risk of
  stale translations on ID reuse (Ankit Soni)
- Reword "once per IOMMU init or resume" to "during IOMMU init and
  resume"; the sweep actually runs twice during init, from
  early_enable_iommus() and amd_iommu_init_pci(), so "once" was
  inaccurate (Ankit Soni)
- Collect Reviewed-by from Ankit Soni
- Tighten the message wording; git patch-id identical to v1

v1: https://lore.kernel.org/all/20261221113708.2727944-1-guanghuifeng@linux.alibaba.com/

 drivers/iommu/amd/iommu.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b..66d61e703007 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1530,14 +1530,19 @@ static void amd_iommu_flush_dte_all(struct amd_iommu *iommu)
 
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

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.7


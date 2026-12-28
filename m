Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486907;
	b=OFUzgeEnYqOgMTolUPwQbXpvyq2CDJ3HdUr+jUVr6YtaquCnXwJaiJ1nrIXdNRlqlJr4
	 vJsfMo3qE7YTkZ5drcSFo/XPr9xPpsT5jxw5mRYuuThWIoX8vEF+wCYrTNy4GxpxaNNRf
	 I1K6Pumrr4mxGw+QdMkbrccjsxeFGrZvkEP9rP2p3v/eQVqPt7C2cEDjUV0Vb/6snqqD1
	 oB5BSKLV18gB19KGwkmaBiO6VTNQcAVw0w2N8wQwmfstO/nKUmDXqecnvBsSRT0isHueQ
	 cW7+0VnBECfJzErmeHzjDzeu5QYVT/Pql0sQmSzS0pUHpnzO7JtQuNS3Be/UhrDDVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KOhqZzhC5fXUO7s/akFEc5z/C4oInC+XYGqrHZ6ZSZQ=;
	b=oE9c+cxKvw/Wfv8XNgTq8YpSO4mJh0qS6lGPQoohJir1JYxXKHmuCNbkxBBcxiZrwIec
	 fx/JX3Bbk5iYyv9OPQgNPuR0odpDzojE6dhH3B3BoLcQY2yaN5v+IAF9eJSIKfoty+VwB
	 +W54xnNtoj3UWM7eBpIA6rsMmYbO1J4cwXNc7SiP/WZMq+eC/GAdxeY2hDHnAxFsR7Cg6
	 kTK8Nd0/SaUYKgRMxeLGW6NX7IiYcTg07DhYoC6cJ28s6V8MQolDQRPgyLzuBNNgkcPYE
	 s5TIDxx/X5Wj9oxc4vXErmaLhlKkv2tQBwFnr6u+3IDCSnVX1Us1wU3k9b7wg+K1nUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6v1E4VA;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D95606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6v1E4VA
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-49429181ce9so3238184fac.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486906; x=1799091706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KOhqZzhC5fXUO7s/akFEc5z/C4oInC+XYGqrHZ6ZSZQ=;
        b=Q6v1E4VAOZloQ1EmiSBLcvGfL1n7ICHhjz0myqVdfwt3+fTnTu621KjVRdVfVGt9KV
         2+8+8T1phhSHPEAc7FiDDb+62GMeCslnH1nQt/qvbXOTGFF9sQ35Jmm/VYtZ+y96QJM2
         HNTe1CPE2lErVJ4UyhW4tGGVVlKOsCFszgzxFiBqfh6dMuVT4/YBQ4CYeYXIeJj9H1FG
         8ow9TQ11Rd91Q9ZPPB/pihxy/KApO5/Zi45vx02JABA4IIYtAdQaZvNL8yG7+9eDgxpx
         b2Ncs4hJ8zMXH+mjgDPcYtdsit9zFCv3tTkQ5tqprL8WneRp7caJTQu00jH7mTwnilks
         Dx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486906; x=1799091706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOhqZzhC5fXUO7s/akFEc5z/C4oInC+XYGqrHZ6ZSZQ=;
        b=yzDIr/RAO2MczknbQ5jtFUgA1zp7e8KgUbOaS+Lt7zZMQ8BkLDwjjtnkd5ne2a9c5P
         1O0pY0C1Ie1H7YsDGAzde69IjgUL/Da1kz4cesT/9uigSHnkqF1vtQWhnInswJF9XwBT
         CArWhYT4XRySfJl8g1diNjM6bX7P5OGHbm+DDndfwlV92HEJigR1WXBS1ORRmpyKkDJm
         tMlAKhC5Q7vcPqqMTRFb7aQmsBTAwftcjOLdt6bJptHdCEVPolYP9ETjMYIBMMhq0aQP
         qntUlCIkyPRwF4zMCYl0WDfthuOwYWzAH89WQtMZF9u1a3wiQrQj/SRXb9M9FxDnEX/1
         fb2w==
X-Forwarded-Encrypted: i=1; AL+hErEUvhOy3EUX+rtTRynoO7uZVps8X2F9wY/degAAOmM2+LtWqZiMEFSdnEhJ7qLE+qEvLYPSfvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnc/xjtS1tI6+W1IxpXw03WT81EJuoBS+qSQsJgrCoqq28Whk5
	hg42TwuuT+maLs75zUnWS1adS3gEC0q9wyDznQtxGQam1KtBKDbJ6LsU
X-Gm-Gg: AZFdTZfxu8OJ4BkDl1L9EUh8BmEwAHV9KWBlz91SgEApLnA7acJLvuaW3vjGCjp9uSs
	IEeygiTRXikDgfXPVquUqQKkQZTN9Vm4LKfItYRzNAMAaR+623yKorOV4d9XELZRT5plYQMfHVZ
	ROmXBvkIMT3S6Kks8YiebJ+pEWlUpu4v4FJsBVv5OlYUsMFR7IotvFt43bL2CrCYmC7AV937iFK
	kF7/V5lIa8neG6m3TVb3eJCuOeTY+MHjbWhDEc5nAPtd0B+RLQJpBTA9j7/VDaqFFFisvBTVBaE
	YehJn74HVISUN7tAXArdr7bIQXQsECtfAQLd4W1S96jbUhGbTzX8XrNUDpv3vme7xrusDxZ/Zwv
	iSawSndKmrThxcM++mpzQYd4IwRX28AckzYCxkbQIhYVVyW/WpDWUWfOfWz7wzaIpwXb2TuYiN2
	tplfDfH7w486dpS7KEJsf0I1qAsaU7A2mE3yxjs8wasc703fJiOjMYDKIJR1/N8BI3Sv/WXfbxA
	5FeX6vwVL9AOsrnQWoRnnDBYBCxslIRxum5G8aTRuK0PsI8kJvFofHrdoeKEhAaCBLYqncTl+PD
	7S5fPi7+Yw9CuHloHhlf3cNYVU+Eq3kt1LrVuJTapYNAyK0tao5nAO2FgMVlvB2CJjlwx2UwBdk
	eQ33ISDeIXW7C07gbQvUymIicANMqmtkJkmFBeCRMp7V47EDWW8Doud8fqyeTWa7OR/s3OBbY
X-Received: by 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr18955460b6e.55.1798486906180;
        Mon, 28 Dec 2026 11:41:46 -0800 (PST)
Received: from localhost.localdomain (c-76-155-138-2.hsd1.co.comcast.net. [76.155.138.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm16646754b6e.16.2026.12.28.11.41.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 11:41:45 -0800 (PST)
From: Deep Shah <deepshah146@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-rdma@vger.kernel.org,
	linux-mm@kvack.org,
	Deep Shah <deepshah146@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/core: Fix page lookup in huge page ODP MRs
Date: Mon, 28 Dec 2026 12:41:32 -0700
Message-ID: <20261228194132.44867-1-deepshah146@gmail.com>
X-Mailer: git-send-email 2.50.1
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

HMM populates map.pfn_list with one entry per base page. For ODP MRs
registered with IB_ACCESS_HUGETLB, each ODP page spans multiple base
pages. However, mlx5 and ib_umem_odp_unmap_dma_pages() use the ODP page
index directly as an index into map.pfn_list. This advances the PFN
lookup by one base page per ODP page, resulting in an incorrect PFN
lookup for every huge page after the first.

If the incorrectly indexed PFN entry is valid, mlx5 can map the
wrong physical memory. RDMA reads and writes can then complete
successfully while accessing pages outside the MR, including pages
belonging to another process.

If the PFN entry is invalid, mlx5 skips the corresponding MTT entry
and the device can fault repeatedly on the same address.

Convert the ODP page index to the index of its first base page before
accessing pfn_list, and pass that index to hmm_dma_map_pfn() and
hmm_dma_unmap_pfn(). hmm_dma_map_alloc() sizes pfn_list, dma_list and
the IOVA range by base page, so compute the IOVA byte offset as
idx * PAGE_SIZE and keep dma_entry_size as the mapping length.

Cc: stable@vger.kernel.org
Fixes: 8cad47130566 ("mm/hmm: provide generic DMA managing logic")
Fixes: eedd5b1276e7 ("RDMA/umem: Store ODP access mask information in PFN")
Fixes: 1efe8c0670d6 ("RDMA/core: Convert UMEM ODP DMA mapping to caching IOVA and page linkage")
Signed-off-by: Deep Shah <deepshah146@gmail.com>
---
Reproduced on a ConnectX VF on rdma/for-next at commit 3e89eb91d933
("RDMA/iwcm: Prevent re-entry in iw_cm_accept and iw_cm_reject").

Without the patch, RDMA operations on an ODP MR with IB_ACCESS_HUGETLB
and more than one huge page read and wrote memory outside the MR. In
one case the device read and wrote a page belonging to another
process. In another, a write never completed. Page faults on the same
address kept repeating (measured with a kprobe), and the port retry
counter (rnr_nak_retry_err) climbed with them.

With this patch on the same ConnectX VF, both out-of-bounds read and
write cases completed and stayed within the MR, leaving the unregistered
neighbour and the other process untouched. ODP MRs without
IB_ACCESS_HUGETLB, single-huge-page MRs, and rxe (which rejects
IB_ACCESS_HUGETLB) are not affected.

A reproducer is available on request. Claude was used for coding and
test development.

 drivers/infiniband/core/umem_odp.c |  3 ++-
 drivers/infiniband/hw/mlx5/odp.c   | 11 ++++++-----
 mm/hmm.c                           |  4 ++--
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/core/umem_odp.c b/drivers/infiniband/core/umem_odp.c
index 327ee0958c900..f3ac54715c3fc 100644
--- a/drivers/infiniband/core/umem_odp.c
+++ b/drivers/infiniband/core/umem_odp.c
@@ -433,7 +433,8 @@ void ib_umem_odp_unmap_dma_pages(struct ib_umem_odp *umem_odp, u64 virt,
 	bound = min_t(u64, bound, ib_umem_end(umem_odp));
 	for (addr = virt; addr < bound; addr += BIT(umem_odp->page_shift)) {
 		u64 offset = addr - ib_umem_start(umem_odp);
-		size_t idx = offset >> umem_odp->page_shift;
+		size_t idx = ALIGN_DOWN(offset, BIT(umem_odp->page_shift)) >>
+			     PAGE_SHIFT;
 		unsigned long pfn = umem_odp->map.pfn_list[idx];
 
 		if (!hmm_dma_unmap_pfn(dev->dma_device, &umem_odp->map, idx))
diff --git a/drivers/infiniband/hw/mlx5/odp.c b/drivers/infiniband/hw/mlx5/odp.c
index 9c91e76029d4a..9d183077130a9 100644
--- a/drivers/infiniband/hw/mlx5/odp.c
+++ b/drivers/infiniband/hw/mlx5/odp.c
@@ -169,16 +169,16 @@ static int populate_mtt(__be64 *pas, size_t start, size_t nentries,
 		return 0;
 
 	for (i = 0; i < nentries; i++) {
-		unsigned long pfn = odp->map.pfn_list[start + i];
+		size_t pfn_idx = (start + i) << (odp->page_shift - PAGE_SHIFT);
+		unsigned long pfn = odp->map.pfn_list[pfn_idx];
 		dma_addr_t dma_addr;
 
-		pfn = odp->map.pfn_list[start + i];
 		if (!(pfn & HMM_PFN_VALID))
 			/* ODP initialization */
 			continue;
 
 		dma_addr = hmm_dma_map_pfn(dev->dma_device, &odp->map,
-					   start + i, &p2pdma_state);
+					   pfn_idx, &p2pdma_state);
 		if (ib_dma_mapping_error(dev, dma_addr))
 			return -EFAULT;
 
@@ -272,7 +272,7 @@ static bool mlx5_ib_invalidate_range(struct mmu_interval_notifier *mni,
 		container_of(mni, struct ib_umem_odp, notifier);
 	struct mlx5_ib_mr *mr;
 	const u64 umr_block_mask = MLX5_UMR_MTT_NUM_ENTRIES_ALIGNMENT - 1;
-	u64 idx = 0, blk_start_idx = 0;
+	u64 idx = 0, blk_start_idx = 0, pfn_idx;
 	u64 invalidations = 0;
 	unsigned long start;
 	unsigned long end;
@@ -305,13 +305,14 @@ static bool mlx5_ib_invalidate_range(struct mmu_interval_notifier *mni,
 	 */
 	for (addr = start; addr < end; addr += BIT(umem_odp->page_shift)) {
 		idx = (addr - ib_umem_start(umem_odp)) >> umem_odp->page_shift;
+		pfn_idx = idx << (umem_odp->page_shift - PAGE_SHIFT);
 		/*
 		 * Strive to write the MTTs in chunks, but avoid overwriting
 		 * non-existing MTTs. The huristic here can be improved to
 		 * estimate the cost of another UMR vs. the cost of bigger
 		 * UMR.
 		 */
-		if (umem_odp->map.pfn_list[idx] & HMM_PFN_VALID) {
+		if (umem_odp->map.pfn_list[pfn_idx] & HMM_PFN_VALID) {
 			if (!in_block) {
 				blk_start_idx = idx;
 				in_block = 1;
diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c8..e28809115daf0 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -923,7 +923,7 @@ dma_addr_t hmm_dma_map_pfn(struct device *dev, struct hmm_dma_map *map,
 	unsigned long *pfns = map->pfn_list;
 	struct page *page = hmm_pfn_to_page(pfns[idx]);
 	phys_addr_t paddr = hmm_pfn_to_phys(pfns[idx]);
-	size_t offset = idx * map->dma_entry_size;
+	size_t offset = idx * PAGE_SIZE;
 	unsigned long attrs = DMA_ATTR_REQUIRE_COHERENT;
 	dma_addr_t dma_addr;
 	int ret;
@@ -1028,7 +1028,7 @@ bool hmm_dma_unmap_pfn(struct device *dev, struct hmm_dma_map *map, size_t idx)
 	if (pfns[idx] & HMM_PFN_P2PDMA_BUS)
 		; /* no need to unmap bus address P2P mappings */
 	else if (dma_use_iova(state))
-		dma_iova_unlink(dev, state, idx * map->dma_entry_size,
+		dma_iova_unlink(dev, state, idx * PAGE_SIZE,
 				map->dma_entry_size, DMA_BIDIRECTIONAL, attrs);
 	else if (dma_need_unmap(dev))
 		dma_unmap_phys(dev, dma_addrs[idx], map->dma_entry_size,

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

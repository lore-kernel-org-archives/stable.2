Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325806;
	b=KBDRimsNps0TlfAHaKrinoc292GNYS+LUtnZvvksDbUODRQ/3g67jPJIkkBTz6Y2UvZJ
	 0Yi2xtzpn1A1TWecgvCjPgESiV46IlOLFx7vqJi3QiF4svSb3fMr/lVCm6+H1tfrXLx/u
	 Y2RkbIIJR/IWZnPr2t6ISPNqQY8+E23Gm+YLJ2Pk81mVlXJeqhUnWpgu7VlzyZgcZE/+/
	 4D1WF4s3PEf8qEdrj7ycCC3+I6A+vHkTxpp5e6oWPz/RhtA3Tr4Cw63Lncmzb8lkCjIk+
	 VMXUqSic3efOU7NOERifk6qjriLPT0L41McKswErRfvXsp+tSzF+FTrDY9bC8EL/Vbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e2O+PXaLXDXoZ0KRgsc3M75DALB5iVS3e06linbSXEw=;
	b=ipDQ8bIhySjGg91JPCFKAtDZWtDPlyHoo3XKYqEYZbKoZWflEG4+xH4FhjNAWTJB0Kaf
	 5H8BMT+Z4g92Ae3DRZ2iSvdQaK4W+Cu0ipC6FLWUxkZDQZFR/eMgSBqaTn1WfWapJMnT2
	 8BgGMWvH/4bpL7V+V/Kj5DrBubl3j2TEzbHO44eTMaRN7lKzPcGMf2Uuo2+hArsZ3ykW2
	 xET5ZVvBwUlZt3dvPqYDwO5USvK9XTq4aAKcCVBnAycsndSY6owin/SLbnCqoXspWQfBs
	 32MIc8tBvQ9L+3lSySBPoOPcRL3UXZbdg0YTy0J/G2nAHFCuWGRgL9vC2J2HqZc3S2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl4znIi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB01606A333
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl4znIi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D2D1F0093B;
	Thu,  3 Dec 2026 19:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325806;
	bh=e2O+PXaLXDXoZ0KRgsc3M75DALB5iVS3e06linbSXEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sl4znIi66nS30nYs3J3mNMo8OqG+kgVtlgswG4munj0ewJgyeN9t//sP1EY2CTsGA
	 sf8c4UM+TFwvBv54PBrfUSsskec6Oh3D4kuxh7I0eNY33MYzo+XHVH/G13qvBqLYrl
	 zRO4o1AOJMWqK97nCnCvsjJQOVLDZtS1h5xqqA2WxGrVCWjsVC//EEM4Li0FIvI/wN
	 ZN14ZmJ68TnkWPZNUE8UM4N7w03boLrKfJ1Gvs0A4tyoA0CYcSe7p88jCNIvi2jVPd
	 4MScnBOK8lsWPNxPO1pLtJQ/bz7X0rxSCMaGvihwLgkzKaAIx+ynxgBo6M/d2Biwiv
	 DuUA4Hzd6Vp9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Mostafa Saleh <smostafa@google.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] dma-pool: fix page leak in atomic_pool_expand() cleanup
Date: Thu,  3 Dec 2026 14:23:23 -0500
Message-ID: <20261203192313.622519-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120205-villain-friend-b1d2@gregkh>
References: <2026120205-villain-friend-b1d2@gregkh>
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

From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>

[ Upstream commit 0510cb5b23037dbaaf57b8ddd6af32cbfc173ef2 ]

atomic_pool_expand() frees the allocated pages from the remove_mapping
error path only when CONFIG_DMA_DIRECT_REMAP is enabled.

When CONFIG_DMA_DIRECT_REMAP is disabled, failures after page allocation,
such as gen_pool_add_virt(), jump to remove_mapping and return without
freeing the pages.

Move __free_pages(page, order) out of the CONFIG_DMA_DIRECT_REMAP block so
that cleanup paths always release the allocation.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Tested-by: Michael Kelley <mhklinux@outlook.com>
Tested-by: Mostafa Saleh <smostafa@google.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
Link: https://lore.kernel.org/r/20260717180442.110954-3-aneesh.kumar@kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Stable-dep-of: ca010d38da7b ("dma-pool: release CMA pages on atomic_pool_expand() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/pool.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 985d6aa102b67..c7bbf32adeacf 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -81,6 +81,7 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 {
 	unsigned int order;
 	struct page *page = NULL;
+	bool leak_pages = false;
 	void *addr;
 	int ret = -ENOMEM;
 
@@ -115,8 +116,10 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 	 */
 	ret = set_memory_decrypted((unsigned long)page_to_virt(page),
 				   1 << order);
-	if (ret)
+	if (ret) {
+		leak_pages = true;
 		goto remove_mapping;
+	}
 	ret = gen_pool_add_virt(pool, (unsigned long)addr, page_to_phys(page),
 				pool_size, NUMA_NO_NODE);
 	if (ret)
@@ -130,14 +133,15 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 				   1 << order);
 	if (WARN_ON_ONCE(ret)) {
 		/* Decrypt succeeded but encrypt failed, purposely leak */
-		goto out;
+		leak_pages = true;
 	}
 remove_mapping:
 #ifdef CONFIG_DMA_DIRECT_REMAP
 	dma_common_free_remap(addr, pool_size);
 free_page:
-	__free_pages(page, order);
 #endif
+	if (!leak_pages)
+		__free_pages(page, order);
 out:
 	return ret;
 }
-- 
2.53.0


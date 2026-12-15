Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376465;
	b=0ftf99376qIZ/hqvEDohAkWn7IAfQnAMomJ46OQaNCTmAkPMaQSMAutwRDOExwEetmeK
	 aEjS6aAXFo734RRn5hx4ApuOvolx7LD4wFshToOFbwt5iGWxRfv8F1LTDkeGPrTcZ1Ovh
	 7FO8nm+Gj6QnypYFHlaozA4eznz3lqbibXlxeo47jdfRBloxDpBaABAAXQZg21pPWi3/x
	 9E1dibgiSzfBeWRKoFpMaY3aBaRq2lleXqs5uJ3rZuTL2XAZyfVR6CfB8AG0EJi7tSAUT
	 hoJ10i0UN1bnr58fGWte05SMOIV+3pb8oXEA12UEjyLigIYq1hlgTM0jNvzM1d9IsWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F/q0FqOJqGAwWJrol4xUwv6wQ8WRzmZ4e7Wiy8ZPrVs=;
	b=dXwtd+9VtQ93EJbaYLXJlqSEc98RFez51/0655Ncq2niEhc50ZpFc0MNPUsfdZF/P23B
	 BvHS7jXPllgX9/FizwNoVQOsSP47v3wQUpEiKsT6nbWg63lnrJuujfD6G3BD4KVPeb3xq
	 hLgCWAbjOkIos61G4TLigTOq+y5M1SrN+Hyt6zyCYcGHiDKNGB7uMFwGe1Vyp5ERa8sP2
	 5fagGo9eG/K7cWqnG7Ti1YL0TxE9VwgiRXPP/9JSGosmjLpzc8uCbxK/aAjasRfMpLpyG
	 PrbadUwAOlRSDG2xl7mXc5g1U/w8/4f94wOyU2aklwqjEUosXwolEtGp5RINZiiGnMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oGn/eqZo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3693E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGn/eqZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DB31F00936;
	Tue, 15 Dec 2026 23:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376465;
	bh=F/q0FqOJqGAwWJrol4xUwv6wQ8WRzmZ4e7Wiy8ZPrVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oGn/eqZoiyDQrEth0FLA/eYl5tHGNzBifPIwLSJD8j4wr8enR24uAbymUKLNO4sqr
	 a3hb7vIla4LotUOgAtdFoBfTXmdD79VJsuRCQVuChXgy32TE0YXG984IfjE7V5iFND
	 RP3PhwqS58jUoX6nDc/6gosGVg8hUQF9dlw/iI9JZS1+rpPFDzzSxNzseZCKT/nEwS
	 Zr+hJQ1b0ZSZqSpzLI+tXW1e1KThnY+XX11oLOYA0nX0MHMHw4X0fOcS7KtjyHtdgH
	 6nZdYL9I3IUQ7b4TzeQ7xksFTOkgU7WVvstn1INEpBAjdgT8N7s94iBbhiJW1sL2Re
	 IEcSKc0A8uBmg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Felix Kuehling <felix.kuehling@amd.com>,
	matthewkrebs8@gmail.com,
	jm5905938@gmail.com,
	William Palacek <william.palacek@amd.com>,
	Philip Yang <philip.yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/amdkfd: Check ownership of device pages for DMA mapping
Date: Tue, 15 Dec 2026 18:14:23 -0500
Message-ID: <20261215231317.4119497-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121547-splicing-educated-1fa8@gregkh>
References: <2026121547-splicing-educated-1fa8@gregkh>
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

From: Felix Kuehling <felix.kuehling@amd.com>

[ Upstream commit 4f29c96e9f07f62aaf2656c62629b39ed569b2cc ]

This issue was raised independently in two contexts: pages from DAX
devices and pages from other GPU hives or inherited from other
processed. This patch addresses both concerns together along with
Sashiko comments raised for one of the previous reviews:
https://sashiko.dev/#/patchset/20261103-kfd-svm-foreign-vram-20261103-v1-1-d6282053cad3@gmail.com?part=1

Before treating a page as a zone device page belonging to the SVM range,
check that it actually belongs to that range based on the
zone_device_data. Non-private pages belonging to other devices or ranges
can be treated like system memory for the purpose of DMA mapping.

Cc: matthewkrebs8@gmail.com
Cc: jm5905938@gmail.com
Fixes: 1d5dbfe6c06a ("drm/amdkfd: classify and map mixed svm range pages in GPU")
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Tested-by: William Palacek <william.palacek@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 643d58cf4b021a3db2edeb402190be2cb432a778)
Cc: stable@vger.kernel.org
[ sashal: Retained the existing amdgpu_ttm_adev() lookup instead of prange->svm_bo->node->adev. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 3b0b92954a6fe..338437c7f58b7 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -152,6 +152,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 	enum dma_data_direction dir = DMA_BIDIRECTIONAL;
 	dma_addr_t *addr = prange->dma_addr[gpuidx];
 	struct device *dev = adev->dev;
+	void *zone_device_data;
 	struct page *page;
 	int i, r;
 
@@ -162,13 +163,23 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 		prange->dma_addr[gpuidx] = addr;
 	}
 
+	mutex_lock(&prange->lock);
+	zone_device_data = prange->ttm_res ? prange->svm_bo : NULL;
+	mutex_unlock(&prange->lock);
+	/* prange->svm_bo may change after this. If that happens, it implies
+	 * some kind of migration and invalidation that would be detected by
+	 * an HMM range sequence number change before the page tables are
+	 * updated
+	 */
+
 	addr += offset;
 	for (i = 0; i < npages; i++) {
 		if (svm_is_valid_dma_mapping_addr(dev, addr[i]))
 			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
 
 		page = hmm_pfn_to_page(hmm_pfns[i]);
-		if (is_zone_device_page(page)) {
+		if (zone_device_data && is_zone_device_page(page) &&
+		    page->zone_device_data == zone_device_data) {
 			struct amdgpu_device *bo_adev =
 					amdgpu_ttm_adev(prange->svm_bo->bo->tbo.bdev);
 
@@ -178,6 +189,16 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 			addr[i] |= SVM_RANGE_VRAM_DOMAIN;
 			pr_debug_ratelimited("vram address: 0x%llx\n", addr[i]);
 			continue;
+		} else if (is_device_private_page(page)) {
+			/* Device private memory from another driver or range.
+			 * This should never happen in practice but it's
+			 * theoretically possible after a process forks,
+			 * creates a new KFD context and, maps the same page
+			 * after the parent got a new COW page.
+			 */
+			pr_debug("Trying to map device private page from another device or range\n");
+			addr[i] = 0;
+			return -EINVAL;
 		}
 		addr[i] = dma_map_page(dev, page, 0, PAGE_SIZE, dir);
 		r = dma_mapping_error(dev, addr[i]);
-- 
2.53.0


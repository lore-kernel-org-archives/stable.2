Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326500;
	b=3bqGXtcokeKR31B4v5046y2FmJTfp3Fs0HROZMu+9vYIl0683jzWSSldnG9/aEOER4BP
	 dCazuBMzm5qVkSfmFoLxAyFeYPpRBbI0P27AqUziLQM6nPs26fIDYMDk8xzs29pgsiGuk
	 ZBfX4qMOjzcCmUmREEnOiLxk/GxcEBqkB+g5+zViHPAj7LToD7RTsKne78ShVqu6ZxWgv
	 i8dczh8MG3sJCNy+G22cejiq7l1wqCPack7O7jVVSqls0mAaOGu2VsSu82EJK6fQg12jm
	 bAkUuaOKKqaviEtO32iTPi9r7mwtvxZ0P+3KLDekfRERaqBDmQuWRszybQ6ZsQ7IyYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/0NGoyF12BPjeXZfsrJmKKqEHAvCA0QvSEvMMCAo7ic=;
	b=2UNZ0cTzPxoGeGi2penR3iSkELmQKYtPW3OdnesM5iefn9KGy9JX/aoq+chShZrGolQx
	 3Us3Xpobr7MwLddhMlrPYAuvF8EBIQXeaght0IofWm0JocRi2/3l5IifcW4/cq8XHrlFV
	 62MRJslMyYxdxidvnAtFcrLZllmc89U27skQ6VWndeWuS2L4rTvoJsWd8BKTdZG+HAtch
	 O497BZN8Y+n6BZsLEand1yMe4C58QXG5oBN16/9X/YoVLBO7DYOmqAHubzP3J/L1ielbP
	 K/sS/REkLnCtV3fI7w/Ioe6TQYIPA+CSBJei2BkHdXniNUCB5jiEulcQh+gwowATcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V62y3kLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528C2606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V62y3kLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4877E1F000C2;
	Thu,  3 Dec 2026 19:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326500;
	bh=/0NGoyF12BPjeXZfsrJmKKqEHAvCA0QvSEvMMCAo7ic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V62y3kLSeUmGBpZQQPutMncJJs9HVPKtF/KI7spkZ3tj09PHHTz8iWCcL62BBCFRj
	 KerxmBgkWbhvUJ4TjN9wXRvm32GPlEdPPubY+GJYGaeyQEhBKbUPpqMEsiBThFR7H1
	 wjkOoeJ2La1OpunvkRBBwKzTNL2eiDVtqpawmpBJpGefvUjnBEaqljuEF362xgE728
	 ArSWwx2w85jPzibO8/CFx/PNYKvXHTTqmLIG+gabM4h4MY8wti8xby4Rym0Zsyffbf
	 6MOToSM0hdXDMMWkblE5Qput+WbsXsyRURH3R6BvzAzTEyu9dtfik4NTynp+wJLKED
	 2tMlgTM5KFBwQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Mostafa Saleh <smostafa@google.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] dma-pool: fix page leak in atomic_pool_expand() cleanup
Date: Thu,  3 Dec 2026 14:34:56 -0500
Message-ID: <20261203193446.653960-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120205-grumbling-salaried-cc68@gregkh>
References: <2026120205-grumbling-salaried-cc68@gregkh>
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
index 8a15b5008b20c..7c55405c8d0da 100644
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327089;
	b=KovHW/ZOqJXSCA82zE0lp5kAflpeuajMF7Kacf8Sm8AmbBgPGDgsSzj5POGYqX4gswag
	 5tJT9ri62UkiBWESXuoys2d8kijj6ZcLj07XWskoqVmccgcWMQkBJmfpJNeDdP0s/ll0Z
	 Agnk29KjzkEUFgCeZ4/Ol6QF69UJk0o6+nz1oERbFogsXgnRSu2bZvoThRuG9w0yT/GC9
	 iY6v4R5CrkITOVtzw1MqpQ5nWz93xOcZ6NFB7xeCmixxJ079ZgfEJMaA7v9ITRPNZzfSc
	 C3WXnqDE3h41wvtKOwXRDVPDZDFMI57NWu1awjMsDdut7nWCTf8qcSQEzNXxQn8ReUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WBmrBNzfWnISUU0EtX3g8VEfvdI6UXjdxy5ejtfAbQI=;
	b=u7JpOKpxI/blgUreb4QHZR915OZHMI1GP64kdoUGAlj9Xji6aikgNrfpL+1HRTq4WJHc
	 36gqTrvEoxqto3MseSfy539iU3rhNOlWTHG5Oj3TLlf7r+VYB4bz29BgJFfMz1iqzXjcW
	 uxLC0QSGPRFviVO1dzLi+MvAXslgPadwu1IRHA3UDTdWLUeKM8YeB+uN+Yw7QskthK+3M
	 hIlOjcWRkNDlUp4Xb0wp+krHUPMauPgRyNRuBUxdR3hc2daRvnvrlsCs9zmRLLYqVJW3Y
	 pKG279iBGFfMMHuOdsVSlbyaRZiU8cHys0YdkzgZDhak+GBZRlyK1ffdvM0lnVRmo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlhxcbD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28473606A338
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlhxcbD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEBC1F0092C;
	Thu,  3 Dec 2026 19:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327088;
	bh=WBmrBNzfWnISUU0EtX3g8VEfvdI6UXjdxy5ejtfAbQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MlhxcbD986dJhG0HTBpzCcmk+oSCoiMl00/qJJ9T0UgjDCIyilg+fHObjlyxEjc1z
	 uRevKKhLfITP05tsE+2fWXBvYQMRsoa7rizQOSOktaWD1Vq/T1jvulolVMkVNRav3N
	 1rCFan83VAHbewpxxjFN/5XqNOAkLe51R3xMSN63kpfbCx1wEpRRo31bDA43uyQRN6
	 mmYfS+dDqK+PoDGJ/HVlTMDy6rX0xsvibA6VWzTVdlGUxoGSbSMRiWjCZv26oRsC7X
	 bAzunr7zBzJROUEdGdPGMuWdyOmJpjVkfz6ymDpIuky8GMU6OJfGkj3qhpeXHl6Rbq
	 D/tMXpQVitUew==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Mostafa Saleh <smostafa@google.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/3] dma-pool: fix page leak in atomic_pool_expand() cleanup
Date: Thu,  3 Dec 2026 14:44:44 -0500
Message-ID: <20261203194433.674726-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203194433.674726-1-sashal@kernel.org>
References: <2026120206-preacher-willow-783b@gregkh>
 <20261203194433.674726-1-sashal@kernel.org>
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
index 3037a260ad36d..47cd8c6df9362 100644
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


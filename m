Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025023;
	b=WNBN24iJyXbQ4+M5In0uDB6z+Tx5RFwYHgGKr+s/s1q+1lBpfooIN/uIr0x7SKWEJOOP
	 FJeya5c43G8RMvylZU6ylGcV9nbohnSwGo+w5CXllhZg9fpb4eM3HSsyuub5oa2khJxm/
	 ZkmfgcJ5FB4PyEo1/tRlkPFVtKfHsN7Nd7XZuj6jcQslUHA8dl/VyHbQX7+hKU7t/Ut/G
	 0rLOgfR35fqA8hj1X/22cRYz31Cz2Xa1F9o9GqkIrR4SK8qC1HMsfDn3LtyscQ3I3RGqH
	 AnSmuSVWPDo3S49CqaGRiZAER4dgrudrCNYh67tUC3Vh7u8Oxx2UVQOs/GWzMsblXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GlKmQ420h9yb72l43XJpxj9lijhMNnbzUAopJyKBeKU=;
	b=KAFktirEW7KmuvKwFS/Rm3GomRcbkT3aNQxGb9wCO5VFOLIZ/iJomD5ehxfrfzAKQ5hj
	 zi+0bTmgdY1WyVS6cRJqzTQY5B4IdnPTT7uY+rm8AdqEUhDo+TvGi2t8DdCt5GQ+a1g9Z
	 XpF9bsQxYvWta0a+cU5dtNo9cOsjfwggA9Q1HuOuKWiC0cSuWJ+Tse3ByscJrJTk4zuvL
	 NSLj/e2/EQCFopn8ITh+x2fCpGUK01BA/EPajTsQc7xCc5XJwNOa9gZaFgieyLKIQOedr
	 NMd7NBjawX38D0Cs22IpPPVtOJjbxSgruTTeF0hgkJHQVrj2zG6iYEmEXo9U4sfo7sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWd86v0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8DF606A31A;
	Wed, 23 Dec 2026 11:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWd86v0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B82B1F000D9;
	Wed, 23 Dec 2026 11:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025022;
	bh=GlKmQ420h9yb72l43XJpxj9lijhMNnbzUAopJyKBeKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWd86v0PX27/aaBveEsbwFgrN+vhvnXDlqZaBNqLTw7Xoei6mzFVsOcgPP6UvLgkQ
	 m7L2fHmKchiwX07K2TZF6uhrJC5GoAjJzGSOiCR95VyNpjSzz11cjLEPWKB71+T6q1
	 ZhH5Ua/c5LhURNk8UYi+gTS/NEMtBErp2hiyWf2JWrCw/6rJWHhOhZ3sqhVFE9XXk1
	 +GSVFZh+iZzhWQSpoXI/IAEAoi+kYbHs/W55lzdiFAz8mYZK0IKwGwxd90qb4R7oSs
	 wMXDMCAYMkbt1z03MJH2KFMrJGBREaMLALpAqFj/Fpvi2V1w6aN4yc7CJWPa4KuwNQ
	 0Es9MVSnbdu0w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 08/10] tee: Reject zero or overflowing page_count in tee_shm_alloc_dma_mem()
Date: Wed, 23 Dec 2026 11:20:35 +0000
Message-ID: <20261223112206.439748-9-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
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

tee_shm_alloc_dma_mem() allocates a buffer of page_count * PAGE_SIZE
bytes without checking for zero or multiplication overflow.  If
page_count is zero (for example when optee_protmem_alloc_dyn_pool()
receives a firmware min_size smaller than PAGE_SIZE), dma_alloc_pages()
is called with size 0, which can free the page and return a dangling
pointer on the direct-DMA path (or NULL on CMA/IOMMU paths).  If
page_count * PAGE_SIZE wraps, a tiny DMA allocation backs a much larger
page_count, causing out-of-bounds memory access and DMA corruption.
Additionally, get_protmem_config() previously narrowed the 64-bit
firmware min_size into size_t before validation, allowing upper 32-bit
truncation on 32-bit kernels.

Reject page_count == 0 or multiplication overflow via
check_mul_overflow() in tee_shm_alloc_dma_mem() before calling
dma_alloc_pages().  Keep min_size as u64 in get_protmem_config() and
optee_protmem_alloc_dyn_pool(), reject zero or overflowing values
against SIZE_MAX - (PAGE_SIZE - 1), and round min_size up to whole
pages with DIV_ROUND_UP() so non-zero sub-page requests (such as 4 KiB
on 16 KiB or 64 KiB page kernels) still succeed safely.

Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
Closes: https://sashiko.dev/#/bug/linux-e7005ef2-6d1a-4259-92b8-60d62935fc52
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Keep min_size as u64 in get_protmem_config() and
   optee_protmem_alloc_dyn_pool() to avoid 32-bit truncation, reject
   zero or overflowing values against SIZE_MAX - (PAGE_SIZE - 1), and
   round up with DIV_ROUND_UP() so sub-page sizes work on 16K/64K page
   kernels
 - Drop Sumit Garg's v1 Reviewed-by following rework
 - Rebase onto latest linux-next

 drivers/tee/optee/protmem.c | 11 ++++++++---
 drivers/tee/tee_shm.c       | 13 ++++++++-----
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index cf9e693b0ebf..e1962eae77d5 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -203,7 +203,7 @@ static struct tee_protmem_pool_ops protmem_pool_ops_dyn = {
 };
 
 static int get_protmem_config(struct optee *optee, u32 use_case,
-			      size_t *min_size, u_int *pa_width,
+			      u64 *min_size, u_int *pa_width,
 			      u32 *mem_attrs, u_int *ma_count)
 {
 	struct tee_param params[2] = {
@@ -288,7 +288,7 @@ struct tee_protmem_pool *optee_protmem_alloc_dyn_pool(struct optee *optee,
 						      enum tee_dma_heap_id id)
 {
 	struct optee_protmem_dyn_pool *rp;
-	size_t min_size;
+	u64 min_size;
 	u_int pa_width;
 	int rc;
 
@@ -313,13 +313,18 @@ struct tee_protmem_pool *optee_protmem_alloc_dyn_pool(struct optee *optee,
 			goto err_kfree_eps;
 	}
 
+	if (!min_size || min_size > SIZE_MAX - (PAGE_SIZE - 1)) {
+		rc = -EINVAL;
+		goto err_kfree_eps;
+	}
+
 	rc = optee_set_dma_mask(optee, pa_width);
 	if (rc)
 		goto err_kfree_eps;
 
 	rp->pool.ops = &protmem_pool_ops_dyn;
 	rp->optee = optee;
-	rp->page_count = min_size / PAGE_SIZE;
+	rp->page_count = DIV_ROUND_UP((size_t)min_size, PAGE_SIZE);
 	mutex_init(&rp->mutex);
 
 	return &rp->pool;
diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index 5adc23a6c86b..4bc1dc0ebf65 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -288,17 +288,21 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	struct tee_shm_dma_mem *dma_mem;
 	dma_addr_t dma_addr;
 	struct page *page;
+	size_t size;
+
+	if (!page_count || check_mul_overflow(page_count, PAGE_SIZE, &size))
+		return ERR_PTR(-EINVAL);
 
 	if (!tee_device_get(teedev))
 		return ERR_PTR(-EINVAL);
 
-	page = dma_alloc_pages(&teedev->dev, page_count * PAGE_SIZE,
+	page = dma_alloc_pages(&teedev->dev, size,
 			       &dma_addr, DMA_BIDIRECTIONAL, GFP_KERNEL);
 	if (!page)
 		goto err_put_teedev;
 
 	dma_sync_single_for_device(&teedev->dev, dma_addr,
-				   page_count * PAGE_SIZE, DMA_BIDIRECTIONAL);
+				   size, DMA_BIDIRECTIONAL);
 
 	dma_mem = kzalloc_obj(*dma_mem);
 	if (!dma_mem)
@@ -309,7 +313,7 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	dma_mem->shm.paddr = page_to_phys(page);
 	dma_mem->dma_addr = dma_addr;
 	dma_mem->page = page;
-	dma_mem->shm.size = page_count * PAGE_SIZE;
+	dma_mem->shm.size = size;
 	dma_mem->shm.flags = TEE_SHM_DMA_MEM;
 
 	teedev_ctx_get(ctx);
@@ -317,8 +321,7 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	return &dma_mem->shm;
 
 err_free_pages:
-	dma_free_pages(&teedev->dev, page_count * PAGE_SIZE, page, dma_addr,
-		       DMA_BIDIRECTIONAL);
+	dma_free_pages(&teedev->dev, size, page, dma_addr, DMA_BIDIRECTIONAL);
 err_put_teedev:
 	tee_device_put(teedev);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


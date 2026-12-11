Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985805;
	b=jO2KyfBW98hEAZZYjpEqDr2ogGsD055E9Z7LFrB9XtOrCCMOfpZN1safUgFK5tkgHL/n
	 534FGDYNaZIXViHiQjqDlZcSTTLqDVGw5kmrQtvyB/si91MG+4D96rrBxlqlZ8k0Jt+6/
	 c/0W2pMRBC6FrHIEWs8kMZPg1S5yiXYOFI0au16ZPv6U0EEfxKAocdCoJBkrzMYRaRlCp
	 ZVGKfdi/U4EAEcxK9KPpanII3aeyfb/o4Fh/0Dudo1J6i35D+tn9L4NdsUhKhDrlRdhO7
	 JKmLLyVWNxJqMC3QMzziBi6JZXGymvOFyCm64VqWqqcYC5VVbWnQxoqGcySYkRm/ljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SSx2gkOfHMaUklHg7Zf9MgwSCiae5LoAeqWIXmO/U94=;
	b=GrO/DXChT/dUXHkto87vlKezh5CWeZgN3k8OyOguSqPlFVN+SMcp+iE3+pyVA9s52eSw
	 HGbFhQ+vfYXl7BAOFvTZ2ZjN6pk9R5xerk4EJDASBW9Nqu+EZOGWXrEeKXXGZyIWSD5R1
	 o4PNqCKkCE2ogkIFDd1o7GeGHosB888dC2z3I6xH94BEYOtef7B/hgsrLS7pVxX+GttRt
	 JZas516Mr7FhjYFP3yGMXFjwMLALLfXos9JA76qKtnw4TZjVAfFfQv9KAJ8tA4V6h1agD
	 OJ35EX+C2R7WWiS3bUWPDicynpU34Hq42dd4almiYTQXYYvstSQJdLkfSHXXTx050UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj0uAwbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523E4606A325;
	Fri, 11 Dec 2026 10:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj0uAwbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68841F0092B;
	Fri, 11 Dec 2026 10:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985804;
	bh=SSx2gkOfHMaUklHg7Zf9MgwSCiae5LoAeqWIXmO/U94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bj0uAwbHRGNdvJLYOSHilJXki4OqZaxZs+6RHMyb68kilbb/8epmBQCc3Qv/lffEm
	 4PWmq7yVkq2KC79z2/F3KCDIov42GYn7C6Ya3Ll0X5qN9ECU63/zU1HL2ptuaQ2iAm
	 TvtQPXmHcDC/tzBLIUylMcHgR6NPQL4G68nIc22xPkNlMPtF4+s76kgNnrDjooxEpS
	 qkkc5S6qVOGSUi74r1NsW7LyFRHXN5Avxvtvn44GW1BdScjidLOM266YLEjpXdsZ5A
	 tOceQKuVu5EIuVhkTs7RkH2UQg3POe0/emn9xIsZ1fOX608GP77lZ2gVAkLKSV3qR/
	 MTN9xmiBrFHPw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] tee: Reject zero or overflowing page_count in tee_shm_alloc_dma_mem()
Date: Fri, 11 Dec 2026 10:40:37 +0000
Message-ID: <20261211104200.3403178-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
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

tee_shm_alloc_dma_mem() computes page_count * PAGE_SIZE without
checking for zero or integer overflow, and
optee_protmem_alloc_dyn_pool() divides min_size by PAGE_SIZE without
rejecting values smaller than PAGE_SIZE.  Passing page_count == 0 or an
overflowing count into dma_alloc_pages() leads to zero-sized or
truncated DMA allocations.

Validate page_count with a zero check and check_mul_overflow() in
tee_shm_alloc_dma_mem(), and reject min_size < PAGE_SIZE in
optee_protmem_alloc_dyn_pool().

Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
Closes: https://sashiko.dev/#/bug/linux-e7005ef2-6d1a-4259-92b8-60d62935fc52
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/protmem.c |  5 +++++
 drivers/tee/tee_shm.c       | 13 ++++++++-----
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index cf9e693b0ebf..2947249b91dd 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -313,6 +313,11 @@ struct tee_protmem_pool *optee_protmem_alloc_dyn_pool(struct optee *optee,
 			goto err_kfree_eps;
 	}
 
+	if (min_size < PAGE_SIZE) {
+		rc = -EINVAL;
+		goto err_kfree_eps;
+	}
+
 	rc = optee_set_dma_mask(optee, pa_width);
 	if (rc)
 		goto err_kfree_eps;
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
2.56.1.987.g2ec0ab4260-goog


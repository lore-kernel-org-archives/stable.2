Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796557117;
	b=s5hL1Sdvg64IMrvQTfOtJqBko/o1CBraYyFlg4wX6SjjtYxu2pyESP1ZOu6otLMkoyc+
	 1efd0sP6A17I9xIgzlL7SD//VRnFaQpfbrqr3Cb7yz0/KXg/aRBy+4k2oGhqRDtxRpI+M
	 WIUtgrJ9ufDB6WxpGc4F456OWHuWPJuM17pFgNipv324E763dGLA4BT+KIOnD16kfEckD
	 uWImp6zKaZU+EF2KSnMmU+tsnGk8NxW6hKC1d7Kr2yfZlL1fIpl/Z8oLkldS4qLQTG1E4
	 E4IC7hRDeTJM/oZeA1JSHAEZ2CW0lzl7/yCLTp1vTmrh3TblOZm30kOaVE1yWuL0oZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557117;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6Lp/FtmCMZ+fO2mjCHQvB7ygXacy8uotHa58DJWDqU=;
	b=LJbzyzVppCDOhCcZ/rrtEPdOHlZYwRDObkfuTH7v49Bub2Bcs61dr1XD8q4Nn9x7v3UC
	 K9DrBkhzcL6XsnDq3PduxWE1Eb71CeqmvuDG8PXAQjlXIUb7ZJDjOeS8hvfJo4vncp2n9
	 RAGA9oEV/Vc+4Hp943FE/EVgOp/Eow51AemYKX1a3Ou+jFLM6PxHAs8/42GUt02XQuiUt
	 UgovhvFnkQ4ll0HNFRL/JZOF36aS/F9m81Ov/Q4K3t+S+0bFMuDZqTLD9FzSxLqFmlc0X
	 G6yLgJssVM3eIvV2+vrjfPQa8uUBnXX8nrEhZtvbb7Ys/DGJ5SKsl++mBBvA6UiyuaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dSf0e6PX;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113A2606A33F;
	Sun,  6 Dec 2026 11:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113A2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dSf0e6PX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557112; bh=Y6Lp/FtmCMZ+fO2mjCHQvB7ygXacy8uotHa58DJWDqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSf0e6PXiofDcOUi9fdM+GFJbRPb1+VEQooNrD/8AF9M1teFNWz51iODMRLfKOIGA
	 ROfj30dwj0qYn0ntFHCUF6M/8hXj0BU1q+fNuj8mlNB2jx3Xn4FmpW55Qf0e/Vj+qg
	 f00O02wJeHUzOZP67fr3nkJk6dUwtxmHk/PGoftM=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 98F1AECE; Sun, 06 Dec 2026 19:38:15 +0800
X-QQ-mid: xmsmtpt1796557106t8j0kf7bh
Message-ID: <tencent_503B7C2FDA544BCD29B3FBB7AE5E059C9006@qq.com>
X-QQ-XMAILINFO: ODQfruXGvXmaqTp72PlCaSg6XNpPSoQTH64sA9RksBvgyuJi6Q5IC9gPWQe0kQ
	 uJUTgCPqQcvbMjOQkko+5G6lxtngwKGVi2RB1UjJCgRRxi/ooD/0V/e/MkiHHDqhFEAJx6SdM6AM
	 oHDLYGkbSKGVrpgovrBcw8Xr73OxZS5cJVkpgn1X7n4CLvXjnmodlANUtuSN31prEaDWTbWtZzW5
	 Xgx1wyQZlLzh6iRJAaDa2CuoL+P6Bc0hoCFRsNOYkzjZOaRmNTTLFTutSZvTU761fKVMbOdpqz3Q
	 t8zsWKeMYVlM+3eabHAzkNreGqPayZCef161m0bWI9g5WhT/WdZ1qNm9iQdb0IEvFMPa1H0OTvfK
	 C5IfvouS5XMozpTkE4mUExp800hoDIerdFiXJGTQm+K2s73PLNCZGczX2ZeubPC8RSiiI+uwC5U+
	 JsLxPaMHq4M7akSwaeRMnw/IMfiojjH2wVocZ5oIdl1SC7hd5ODmOTkNMa1cxTKSdHtzs1GTfVYB
	 n9fbaZFqk+lff41Ags9E0KwKzf8cCeMiYnRM0qKvNr3U//bFtA4cL8ZIuybb9+TiyfE2tmPkxNzf
	 NtjadX/v5ck7KXrjZa52yjLqOzf+tC4BRSUBcWlPHsbVTxEocrVMfTLWNpcbrXaYFjnfB5+L3IZY
	 O1wqSN31oXFAO6Gw+IgYZENloy/0XEPGw4zwK6Bv9CxoxsCQFRDqkEffPxRXcWTZl9hownGutK9C
	 iOnImyhCWWAuS9OnfwKYf6knbUCQHRMmSBHyNN2dX12UzF6/HLz30I9QYyyQ7vi+iMdNFiRSDD7j
	 d1V1av15mK5rpdQJFbPP7mqeVn0YBsmucd7NznvSY5QHeVuyYbhoDIX7W9T9o8/G3b+pnNYh3H95
	 NpFwmawo3QDxLcAvpnaphlgZ0mOaFZn1HxDtvSg3PUtnf/pkj3wRZ8a2dbD0/qfNfIbJBHyT6LG0
	 Hm9FnIQMFqlB8Ckg213gRtiWqLVKMtwV3IM2sWRckiILTbJr1pqGA7NSlL90c0ZPl5b9DmmsDqVD
	 gW3Lofy45oT+UU6nzptQDZcBjUnoCtmwUDYsoRqvJd2R5Y9dAiJTLrRqctjzBK+ODfuihOlC3rjo
	 VPr1mQXxIm4lyML6Ytoi/v/HvwmvqrQ1ve942fkxJwFO5d5Y0=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jingyi Sun <1045704958@qq.com>
To: Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>
Cc: op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] optee: avoid phys_addr_t truncation in dynamic protected memory pool
Date: Sun,  6 Dec 2026 19:38:13 +0800
X-OQ-MSGID: <20261206113813.9768-3-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113813.9768-1-1045704958@qq.com>
References: <20261206113813.9768-1-1045704958@qq.com>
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

init_dyn_protmem() allocates DMA pages via tee_shm_alloc_dma_mem(), which
sets rp->protmem->paddr from page_to_phys(page) (a 64-bit phys_addr_t on
32-bit kernels with LPAE, where optee_set_dma_mask() explicitly enables
pa_width > 32). It then passes rp->protmem->paddr directly to
gen_pool_add(), and protmem_pool_op_dyn_alloc() /
protmem_pool_op_dyn_free() pass physical addresses directly through
gen_pool_alloc() and gen_pool_free().

Because gen_pool stores addresses as unsigned long and treats 0 as an
allocation failure, a dynamic protected memory pool above 4 GiB on a
32-bit LPAE kernel has its upper 32 bits truncated: allocations either
fail with -ENOMEM when the low 32 bits are zero, or return a bogus low
physical address that corrupts phys_to_page(pa) and underflows
*offs = pa - rp->protmem->paddr.

Use gen_pool_add_virt() with PAGE_SIZE as a non-zero synthetic virtual
base, obtain the full phys_addr_t via gen_pool_virt_to_phys(), and map
sg_phys(sg) back to the synthetic address on free. Also pass the aligned
size sz on the allocation error path to match gen_pool_alloc().

Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/tee/optee/protmem.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..716e2b257ec0 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -57,14 +57,19 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 		goto err_put_shm;
 	rp->protmem->flags |= TEE_SHM_DYNAMIC;
 
+	if (!rp->protmem->size || rp->protmem->size > ULONG_MAX - PAGE_SIZE) {
+		rc = -EINVAL;
+		goto err_reclaim;
+	}
+
 	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
 	if (!rp->gen_pool) {
 		rc = -ENOMEM;
 		goto err_reclaim;
 	}
 
-	rc = gen_pool_add(rp->gen_pool, rp->protmem->paddr,
-			  rp->protmem->size, -1);
+	rc = gen_pool_add_virt(rp->gen_pool, PAGE_SIZE, rp->protmem->paddr,
+			       rp->protmem->size, -1);
 	if (rc)
 		goto err_free_pool;
 
@@ -135,6 +140,7 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
 {
 	struct optee_protmem_dyn_pool *rp = to_protmem_dyn_pool(pool);
 	size_t sz = ALIGN(size, PAGE_SIZE);
+	unsigned long va;
 	phys_addr_t pa;
 	int rc;
 
@@ -142,8 +148,8 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
 	if (rc)
 		return rc;
 
-	pa = gen_pool_alloc(rp->gen_pool, sz);
-	if (!pa) {
+	va = gen_pool_alloc(rp->gen_pool, sz);
+	if (!va) {
 		rc = -ENOMEM;
 		goto err_put;
 	}
@@ -152,12 +158,13 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
 	if (rc)
 		goto err_free;
 
+	pa = gen_pool_virt_to_phys(rp->gen_pool, va);
 	sg_set_page(sgt->sgl, phys_to_page(pa), size, 0);
 	*offs = pa - rp->protmem->paddr;
 
 	return 0;
 err_free:
-	gen_pool_free(rp->gen_pool, pa, size);
+	gen_pool_free(rp->gen_pool, va, sz);
 err_put:
 	put_dyn_protmem(rp);
 
@@ -172,7 +179,9 @@ static void protmem_pool_op_dyn_free(struct tee_protmem_pool *pool,
 	int i;
 
 	for_each_sgtable_sg(sgt, sg, i)
-		gen_pool_free(rp->gen_pool, sg_phys(sg), sg->length);
+		gen_pool_free(rp->gen_pool,
+			      sg_phys(sg) - rp->protmem->paddr + PAGE_SIZE,
+			      sg->length);
 	sg_free_table(sgt);
 	put_dyn_protmem(rp);
 }
-- 
2.43.0


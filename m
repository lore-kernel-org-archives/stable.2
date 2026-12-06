Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796557109;
	b=oKM+bU7/pctTvw/ltzKMcN83WP6jqcWQPf3mom+NdXAJ3aodvGcnvhuHUI2h6hJaDQxp
	 1JnwCV3YORNNRgQlYu2YyFe+/xv88xoiygWMKkiYiCiDXEFd2rRoTPbhj1dZpZC/qib9U
	 /50S0GNkbCgC7IFH+pz7ZoIWHeZqEe2Cf0pkrrE/WJs/I+DwIdFHQrPA1r3MoZnTS9E+H
	 2jEC3Z8ch0vmxn1T+lTXQxxpmgbKw2gPW/oeuahqeS95SpEpmJ3N+/88haUCKQNWsBv51
	 wZhNvhBZwWFjXvI7z4I0TRfTL/8iBDgydb9mjwlttcNJq9BGoJkGfGVbz9G3lJ0+kBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557109;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mbS15zT8EGVhLwYgEZMMSTZGITtqsEe1AazM6qAl9Y0=;
	b=doPTkLLc5lquKj035j4v9qViRns2pKtEVVICidv1qJe18T1RqLFdKLd7rUEpu8w7jKyC
	 GpMNsxbh3ieII2DkTPzx85GZWCDGz3tL1DZ4lP1B7zzabFq4eVHJ8+ck0MjFlndremG1H
	 8ME7s9aYviD3lQDIEaHkKi8qkCAWjijAOvHMSW13gA/eL55fQE3gqPIYeBkTQNsxoiK0p
	 SVDFkZ02z6a85m7zfMeBvd9bxapUDdnu4HGamJw8TSt0xlMWCpqStoQkkAKPuTnQSHyP7
	 GRu3A1uUhG+PwrQUTN+KTLufsde0EdnijSfqxh8OCidPNpq6+2ihXx1kCq28nHSeRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NDj4vTKM;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C44606A33E;
	Sun,  6 Dec 2026 11:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C44606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NDj4vTKM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557106; bh=mbS15zT8EGVhLwYgEZMMSTZGITtqsEe1AazM6qAl9Y0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NDj4vTKM2YQD7VN2TLPBWaQ7ChuijldmzjvLCy4+YSV3+P0OzVyBWVNvbX7Ci2g6e
	 hNFEdLPyvf/wZrpN3Gl+YdlLvosSCVnsAF3PisZm2cgHHzVnDZvqTix6y2xnJMW5l2
	 N4lPqHytUYvdqVNMG5We7hkjv3J+6wkrfjcNuwwQ=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 98F1AECE; Sun, 06 Dec 2026 19:38:15 +0800
X-QQ-mid: xmsmtpt1796557100t0dfu0zl6
Message-ID: <tencent_808420E165D0F45BE84E71DD3D75EF2BA209@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5i5FyuRn75HevwmQHEzKebeu/33WJ8tedZZHFZTC4JCBmK4/cqz
	 blk0rkwgXz6gqK79u69sKfQcAIHTDnvRT1+IHWxHFTENs0IxdFgImzbiL8vizGSQh7KKIXgwlTtL
	 bSWUQy3LSWWyXzORYfr56Fk6a7gktp1/DhbCB9V5gnOHBq0qMHqvAliqknWsgEGqq0WhaBYrP8gV
	 ixBLRWJtyGCunMc1ys46WKFgfCa8zOZBi6FOtov/+N+44ZLCMBqeA6yARH0oJL9eCnmyZTjS/Q7+
	 386gMtxq7GgMOx4T8n2VVUxlEZk5/AI2d9zTnT5hnGwrNj3PYpT8R4M3jaB0k98ukB2h1XBg0/ac
	 qP/zSf2XP4l3YmPCWUXRZ5QgYgTPWs4295VHqEdkeUR2BEVtl275EpFy+u0v1cB+f9FaAwIMrmj/
	 rgx4vtvSmPdg1WYd4rS/ElahLTEZqjnwZEGont95o4E+RWZVBWrG43RZzyi+4Ec6C8qx3Fh96eeg
	 2/9nJRcWxkUOEHrH9CibUNi0Ouv67Zi2eKMZmqKt6sdqbbaP6vRTTxICZBk09OY3yZ5VbAEA3+4+
	 0KdYjiqm1tbzOpd/miY0a4a/5bwzxYbxjf74RAfoaz3FR56SNI8medYwlpptKFbQGraa4kTub7WG
	 RedkkxR3kq7KJF76S30p5c1IBNpEuZeqwrGnt95aIbwpA21cDKnd6Ji3l8bURT9hEa32tzAPtxYb
	 f8UJuWumiiFM9d9NEMu6JWCxIykreJsoGIbToWkGSe3ssgDusoL5rSt2XszZOUfCIMhm3jRLjV9l
	 9nP6Ly/369mt5mj4Trfd/e1UdTHJIsp2+Bk520/LgvuRP3Oh6grKFOiwpe2bgW85r47pvBhwQ09r
	 diq1Vk4IDodE6UYAb5qUKR+dVZpb11l9bSESmaNcwSkm6OLV3f1wOEcZ0mehVhEV2pWXDDRgQ1+M
	 HHnO7MN5vLiqsTdG4BwXaMyVnjFaohiTbvKqURocgPTHInLZ2KsSWBqsv3K+i1isIHbclB8qP4rA
	 vTpBcyJcoqqYh1XeTzHX7y5pLpcRjUR0JZ4tk/P21fyiBBs92A9sPWB6XRC2uuR2qE3R2z3mEOvN
	 /BhD0+
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jingyi Sun <1045704958@qq.com>
To: Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>
Cc: op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] tee: avoid phys_addr_t truncation in static protected memory pool
Date: Sun,  6 Dec 2026 19:38:12 +0800
X-OQ-MSGID: <20261206113813.9768-2-1045704958@qq.com>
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

tee_protmem_static_pool_alloc() takes a phys_addr_t base address and
registers the pool via gen_pool_add(), then protmem_pool_op_static_alloc()
and protmem_pool_op_static_free() pass physical addresses directly through
gen_pool_alloc() and gen_pool_free().

However, gen_pool tracks addresses as unsigned long (32-bit on 32-bit
kernels) and uses 0 to signal allocation failure. On 32-bit architectures
with a 64-bit phys_addr_t (such as ARM with LPAE), a pool located at or
above 4 GiB has its upper 32 bits silently truncated:
- if the low 32 bits are zero (e.g. 0x100000000), gen_pool_alloc() returns
  0 and allocation fails with -ENOMEM;
- otherwise, phys_to_page(pa) maps an unrelated low-memory page and
  *offs = pa - stp->pa_base underflows.

This was verified on QEMU ARM32 (virt, cortex-a15, ARM_LPAE, 6G) with
"mem=1G@0x40000000 mem=512M@0x140000000": allocating from a pool at
0x140000000 returned 0x40000000 instead.

Register the pool with gen_pool_add_virt() using PAGE_SIZE as a non-zero
synthetic virtual base (matching tee_shm_pool.c), recover the full 64-bit
physical address with gen_pool_virt_to_phys(), and convert back to the
synthetic address on free. Also reject zero-sized or overflowing ranges.

Fixes: c924c65f52c3 ("tee: implement protected DMA-heap")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/tee/tee_heap.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/tee_heap.c b/drivers/tee/tee_heap.c
index 007c00156520..db8fb2b69cac 100644
--- a/drivers/tee/tee_heap.c
+++ b/drivers/tee/tee_heap.c
@@ -399,19 +399,21 @@ static int protmem_pool_op_static_alloc(struct tee_protmem_pool *pool,
 					size_t *offs)
 {
 	struct tee_protmem_static_pool *stp = to_protmem_static_pool(pool);
+	unsigned long va;
 	phys_addr_t pa;
 	int ret;
 
-	pa = gen_pool_alloc(stp->gen_pool, size);
-	if (!pa)
+	va = gen_pool_alloc(stp->gen_pool, size);
+	if (!va)
 		return -ENOMEM;
 
 	ret = sg_alloc_table(sgt, 1, GFP_KERNEL);
 	if (ret) {
-		gen_pool_free(stp->gen_pool, pa, size);
+		gen_pool_free(stp->gen_pool, va, size);
 		return ret;
 	}
 
+	pa = gen_pool_virt_to_phys(stp->gen_pool, va);
 	sg_set_page(sgt->sgl, phys_to_page(pa), size, 0);
 	*offs = pa - stp->pa_base;
 
@@ -426,7 +428,9 @@ static void protmem_pool_op_static_free(struct tee_protmem_pool *pool,
 	int i;
 
 	for_each_sgtable_sg(sgt, sg, i)
-		gen_pool_free(stp->gen_pool, sg_phys(sg), sg->length);
+		gen_pool_free(stp->gen_pool,
+			      sg_phys(sg) - stp->pa_base + PAGE_SIZE,
+			      sg->length);
 	sg_free_table(sgt);
 }
 
@@ -465,8 +469,9 @@ struct tee_protmem_pool *tee_protmem_static_pool_alloc(phys_addr_t paddr,
 	struct tee_protmem_static_pool *stp;
 	int rc;
 
-	/* Check it's page aligned */
-	if ((paddr | size) & page_mask)
+	/* Check it's page aligned and fits in gen_pool's synthetic range */
+	if (!size || ((paddr | size) & page_mask) ||
+	    size > ULONG_MAX - PAGE_SIZE)
 		return ERR_PTR(-EINVAL);
 
 	if (!pfn_valid(PHYS_PFN(paddr)))
@@ -482,7 +487,7 @@ struct tee_protmem_pool *tee_protmem_static_pool_alloc(phys_addr_t paddr,
 		goto err_free;
 	}
 
-	rc = gen_pool_add(stp->gen_pool, paddr, size, -1);
+	rc = gen_pool_add_virt(stp->gen_pool, PAGE_SIZE, paddr, size, -1);
 	if (rc)
 		goto err_free_pool;
 
-- 
2.43.0


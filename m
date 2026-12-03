Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324996;
	b=MDiDHuxkXfTxtufQvotKl6mIhL8NcwTpFJbUGjmtpUj30kedCwv7Z3QQnWRmBAHERQpA
	 /jV3YWIspDa9c0/NZaeT7UJ1iwZjH9Z2EPcFbRpVaZcPJnIB+iwJHUxJGrrE6ptJMEXrR
	 TKFjTaBeGFgciqHo19CtvHpyMK0FtgZeTP2yH+b99RjNvZosHwl1F21/cmnjCrIrPvkAH
	 Aywjrg2xP+ndR4PTbJr9oGGTcJft+fZuDj3fcfopNVJ4G9WOvnh7YnxXresBDGQLHJmuI
	 nGxR3BrUzqffnnDhIVUKEYatUqwVHplMSDp1kkv0TtDqEnDuMIfkJ0oxNXGeMV3q9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e2O+PXaLXDXoZ0KRgsc3M75DALB5iVS3e06linbSXEw=;
	b=XgFSgZhMQe24z6q2PFFdc9Rx4JeqN+SejC4YwbRLNFVeTEgw67rgpJ4E6lj+O8Sqf8wI
	 tGdEBJix1jE2ruywW9GNrjbJHDey/SRd1skitis0vH88EAAWi32P5FR0nMppTheCRXEBs
	 DFBj5IO0eUx6ZMc35dqqWFVjeZAqVoTo5JqK0T3OTZdruLmqWWzDgZKnPwMKj1EYhEQeG
	 FPmUccd8Rf80KzMHsHL9bpHtFGstixSQDX1jC0Qkpd6KHnxHM0ohBW86h1BZ6cg9f0EUv
	 sYeK94+szgzUGeiI8vfTsXB2JxaGO5BIoBTk8vEWxENLbZR4fWUAbwq7DFAyxqAzP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKz3IKOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6709F606A6B1
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKz3IKOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD231F000C2;
	Thu,  3 Dec 2026 19:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324996;
	bh=e2O+PXaLXDXoZ0KRgsc3M75DALB5iVS3e06linbSXEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MKz3IKOHQlN6iGK301/DvJnBtee7Tbs3qVMhB45vtxTN55hKVp9KAbzc81LMJIo5g
	 izXP5L19v3n8HzmUoRHaU7M8E3KYQ0ldS+XqSRrmKYcTGkP2GWR5hwZBFiOrIdpVe7
	 aVpwazdkpDTb3o+JyVbJgXje+OGxHIaKGLwkkoqRIpNcQc+I+J/4nRRAEwECerfEk9
	 bE/bvzTTKkebISmYfK+dxNbGXX/7kz1TGKHMJl0KPu/hG0Gpz7ShzMOxDEg1AB7aBm
	 YrZgR8dnt2O7UzyNHlon91sxvxsbDyiV14qr1xCXt24VRjJOsD1ejaBbUsadV1dqzQ
	 J7wI90EM6T1bg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Mostafa Saleh <smostafa@google.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] dma-pool: fix page leak in atomic_pool_expand() cleanup
Date: Thu,  3 Dec 2026 14:09:52 -0500
Message-ID: <20261203190941.605191-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120204-submerge-amount-299c@gregkh>
References: <2026120204-submerge-amount-299c@gregkh>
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


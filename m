Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370844;
	b=GbSq+LYGPpZpIVqlWfu3IrlWEjR7cB7MqKzUzcQEGeiQYW+fiTwzy2zlEj9e7ZmGhslU
	 tHBibNQYHf0ic/ok2rATcToYnhWt9or1LgBzcViPmaBtdtrQY/zA8AOaxol3mRgo/U5kw
	 epwjMoECYvTWYIOqI+50bATFdUyGSC2Jjx6kf3XVjQ+/L2aFTC2gqGLSmqFhPv8kMpUdO
	 DK7CMwPIYk62MBtdvpS1Xl/A6TxyUKGSO1Bh8h8G0WIkiG8BovS4ZUmQbyt+b3mxw0paZ
	 KybkHldlJKPl1109+H/gezc2SdeudvGEZiP1WKM4nuJjFPQ95OPP9WHm9lBVU89iUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VFWlF+C8D/0JTLSSsvMIRKx/AFuRBXAXo4DsGqIt6EU=;
	b=4u0WZgtoKLVvfprsbZXv2oErEBOWHQdTEOHdZ8q997GZCNRc4i4tuZR0ov9CetkKzbSN
	 rVtduzlagAi6ZeDdrq8IOD0FfvOqv3Zpcyx4D2G4TZmFVA99ldjWyIMShXB5ZNN9ixr3W
	 FceNBRmqmY4uCEK074mgHy8cQ6DVht0x4K5osZ2tqb2ZdS+c/XWoLo8GRhbpqaG6m6uSI
	 WXLg03mjvYFiu7QQlWbZA/vXTFcTLAbPYq4gtnJEM5qB4vp1rOBDBTnqg4JzWeyw0wFbh
	 wO9GX+OWE+pN7qmzslk/MdJ2KE4nOE5DUqjSwofbFsUCqLvgscTAmDcpb6pI6i+zJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrC8Z15E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7185606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrC8Z15E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB22C1F01567;
	Tue, 15 Dec 2026 21:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370844;
	bh=VFWlF+C8D/0JTLSSsvMIRKx/AFuRBXAXo4DsGqIt6EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JrC8Z15EaIedWqN257A+Mm7dfx8WrP6k31CZD2Dto/55Qfh37mrOrMPNDQz7fwUw5
	 thsV8z2IhEDrRU4AjYdElwPMGYAt/ydNn77Yy1MMZegOXEBCBoyfe3O2wGT2N+kz8a
	 vUrQ1Jrhsnd/5TX3ojiCf+V4lxyDsmhjsRpDybjefXvnwi8K9ADTlNg6+iihllj0TL
	 d9UtaftqmmJ5XcTJN0/N2H4nSiYBrAhTRr4AO/u6dhZxC65wedpqciq8Qw58Qv02UE
	 IbS2ehthlWEuSwr9qxFu4qycBGL+R3xajKqoMPwNv8qI4UIwGH6hJYbrR631noy3zS
	 ORdgGVBIb/qTQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] tee: shm: sync DMA memory for the device before it is lent
Date: Tue, 15 Dec 2026 16:40:42 -0500
Message-ID: <20261215213959.2745473-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121513-gullible-crane-7f86@gregkh>
References: <2026121513-gullible-crane-7f86@gregkh>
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

From: Tyler Baker <tyler.baker@oss.qualcomm.com>

[ Upstream commit 6a03553ffeb58e618b8938b11f59b8c8729f278c ]

tee_shm_alloc_dma_mem() returns dma_alloc_pages() memory without the
dma_sync_single_for_device() that the DMA API requires before a device
uses it. dma_alloc_pages() zeroes the pages through the cacheable
linear map, so the zeroes can still be dirty in the cache when the
optee protected memory pool lends the pages and a Secure Data Path TA
writes them through its secure mapping. A later eviction of those
lines overwrites the TA's data.

On an Eliza EVK with OP-TEE as the FF-A SPMC, a TA decrypts into a
protected buffer, a read of all RAM through /proc/kcore evicts the
lines, and the TA's digest of the buffer no longer matches:

  frame 0: 0e534d8c..., reference d98ddba1...

Sync the allocation for the device before returning it.

Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
Cc: stable@vger.kernel.org
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
[ sashal: Adjusted context to retain kzalloc() instead of kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/tee_shm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index a9c85a79fe3de..29e31ecb8a938 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -297,6 +297,9 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	if (!page)
 		goto err_put_teedev;
 
+	dma_sync_single_for_device(&teedev->dev, dma_addr,
+				   page_count * PAGE_SIZE, DMA_BIDIRECTIONAL);
+
 	dma_mem = kzalloc(sizeof(*dma_mem), GFP_KERNEL);
 	if (!dma_mem)
 		goto err_free_pages;
-- 
2.53.0


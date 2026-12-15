Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371258;
	b=BeTKSFEC4eYjK0DBMjNbZo/C0tkc4QU5EhQTm2F9G/ZyLjS/ZYTwe9n2hOfrOFPs5BTy
	 OFzSIZDazV9Al+vmzrkK58/PwdDjw9811oOa+iLge6t7sfDO9/fLBz/jzW4EtX0Ye+NrZ
	 WSFLVpNlBkoe7ZACVr04cc3KqT/yZY3Wwv3XIsEfH95t4dzfNAP1Ytw81RBd3Jp01txIa
	 2d7scXnMwdpPWBinVOcV+EK+odQuYRus5YA7ab4/aQLNFIzcTL1UDywQylkMUUwMhENLp
	 QcjO3LcbXcXHhhSfqaBGcZKvOQU5YMnZKZ6g5geXgC3W/32arH+hD2l1CSS4q2aDIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iArDmSf4lIfMRePEMtjNJQLrugKsSUQPuarGgiDD/cE=;
	b=OxHkDrWDcaw2byGQuXqYmPlxvZilK/3P25HYmhl5hWWys9vmbqZngt+jZyEZomR/24BZ
	 veNQ5YiRBLRwedmPW0d04t5EeDB/BmvB7UezyfnMMw91lftvZfXPJdzxS+KzPHCWaaU+X
	 kpD57XzdTPUnQdUSokmTw4BuicLzMZAsphntvWkRCqXgj6zODDBia02HD1CusqKKbWJ2p
	 98CgpN1/gxIhNoZnecVCoUf173UkLt9jmegOc6bJZnEbPFiSTrWMxpbf/gN8kbi4Pmogb
	 dD4j/cT2nrqiDbgtCSJ1Dk529Fau5cBv6jLjjhdkmt5o++PEXvjZeojOixBxtDrDdPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZW7LXt6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E21D606A6B2
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZW7LXt6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B9C1F01803;
	Tue, 15 Dec 2026 21:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797371257;
	bh=iArDmSf4lIfMRePEMtjNJQLrugKsSUQPuarGgiDD/cE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZW7LXt6YRsvZbG5tu+OHFI0YbWfX+9dfXpKSc3JRr+WuHn22pfza9fsGRFFUeNGD9
	 OxQKzk2vkBv85/EPrZTGSkhbDFTU6k6AGhf1VDSLKqT74m4ZuW5buAKb6VTuvUSrYk
	 pYvG810MhXyzct92m5B1fDaRPg9t47CAoa4Xr6VuHovJMd74IFKsQGjf3ZlEvVt5SA
	 I0uOsk09GkNj76JPWU9YKAY6KeGr/ZM5etQndSwmVAL7p+LOchqmHfOQfgm4+U22dK
	 5gmTcJXXDaJViiTwkZyzV5h038sYUEz0v2AGoaBTxjkgmoDx+kZHyB4uf+O+R9BrdH
	 qSPjcNkpQh0pQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Georgiy Osokin <g.osokin@auroraos.dev>,
	lvc-project@linuxtesting.org,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] tee: shm: don't warn on an oversized page array in register_shm_helper()
Date: Tue, 15 Dec 2026 16:47:36 -0500
Message-ID: <20261215214705.2865432-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121519-scabby-celibacy-f904@gregkh>
References: <2026121519-scabby-celibacy-f904@gregkh>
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

From: Georgiy Osokin <g.osokin@auroraos.dev>

[ Upstream commit e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5 ]

register_shm_helper() sizes shm->pages from the length passed to
TEE_IOC_SHM_REGISTER and allocates it with kzalloc_objs(). A length above
2 GiB makes the array larger than the page allocator can serve in one
block (MAX_PAGE_ORDER), so it trips its order warning; on a panic_on_warn
kernel that is a panic.

The size comes from userspace and the request fails with -ENOMEM anyway,
so pass __GFP_NOWARN. kvzalloc_objs() would not help since kvmalloc
warns above INT_MAX as well.

Fixes: 033ddf12bcf5 ("tee: add register user memory")
Cc: stable@vger.kernel.org
Cc: lvc-project@linuxtesting.org
Signed-off-by: Georgiy Osokin <g.osokin@auroraos.dev>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
[ sashal: Replaced kcalloc() with kzalloc_objs() in register_shm_helper() to match upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/tee_shm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index a9c85a79fe3de..c11bcfc0c0bba 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -442,7 +442,8 @@ register_shm_helper(struct tee_context *ctx, struct iov_iter *iter, u32 flags,
 		goto err_free_shm;
 	}
 
-	shm->pages = kcalloc(num_pages, sizeof(*shm->pages), GFP_KERNEL);
+	shm->pages = kzalloc_objs(*shm->pages, num_pages,
+				  GFP_KERNEL | __GFP_NOWARN);
 	if (!shm->pages) {
 		ret = ERR_PTR(-ENOMEM);
 		goto err_free_shm;
-- 
2.53.0


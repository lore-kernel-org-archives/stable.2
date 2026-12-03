Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324997;
	b=qxLXmP2dJ9idP8+gpAjA/cqjYuNRFF7VDso38lz3tXqNqrl0vP5YGWGeFOJAs2wygVmQ
	 P8NchaJ/WXlRt5EhTyBNhBQYXyzMJPevHOQRSIG2Qvd4qrBYWuix/PQD6AYY18AUq6dvl
	 yRzabyQf8QL23ul+iUROQTaj7xlA1t/M6PUCjHuJvgVOEnN1mfowSO2nNPK0vL1z1fUS/
	 CvLWGBS485Ntv690rrDBV32t2XDPkBdqC//Bw1tJSiI9XIisS08W9hFJsUnq/Y9FeOY3W
	 9fic028o1BjpVdohstNWMwqCh0DBuOdY3DMBq3AxYPqw1WioCcmM/6I+/2L9LHMf3SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9WwcAAvHkPt0JSc5mHpD1TkRunTmveqOIDnwWjJF0CI=;
	b=dCSMm+KZVl7lD5WnpUoTdrYPrgxX0D5FaAHZIOA7hsWzoXfGjWyrKowDJDraMsdSmd9+
	 1w86vxLEKJY3JCxhKoKK98h8yk/CHf0OPfRoa1js7KclNGrmD9KO9vkEpN+ICTwLkAVoZ
	 BhV5VCFsjQvKvYfl197MhEIDiTsJcTwVPbsX8MEGzG4QoR2guyRjgOGXek7X8eBaMsoai
	 mb4/8xM58/G4G2X53ykpPOXtat0V5th3HtXV5fRpc5MjuvKTG4vRVLi5LvZUDRTK7qI0W
	 Jn9b9wHw53DIVXfEw3Cr0W7id8mV3Q4gJbOZTGh/76uVPlIEeLmg6nVtVj+HhjvPZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6PDEfs2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9679606A6B1
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6PDEfs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518601F00931;
	Thu,  3 Dec 2026 19:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324996;
	bh=9WwcAAvHkPt0JSc5mHpD1TkRunTmveqOIDnwWjJF0CI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c6PDEfs2Tb0wpq6a+0lS6eKalCxjmzH/wy1YV4c+ylFrlimmzueJXpUSiK95diD98
	 3Tcz6776DS6oN2kfZZ85KoNSr8AsyuWH1gScTxIYZdIf1eXfyH/C5gj0o9ZZs8j3tA
	 ZhpS5v2UjL7y3DtN5QirYwr/RwX/RVFp45onBF2cIZJtuUljuBtoCUcooth/KFuTvC
	 e7flLCIw4dEJNJFAqAmz7WMNlSUzxxeyiBcR4qjIVKY43WnJTTwAH4fYyepa2ccuSn
	 rd/pmCt94rxel54Xf2dehk0scGQ5F0j/Tc+tL/sxqEx/XnyJfESrLzqCVp1vK4fPE6
	 SKMSxZWoqr/WA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] dma-pool: release CMA pages on atomic_pool_expand() error path
Date: Thu,  3 Dec 2026 14:09:53 -0500
Message-ID: <20261203190941.605191-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203190941.605191-1-sashal@kernel.org>
References: <2026120204-submerge-amount-299c@gregkh>
 <20261203190941.605191-1-sashal@kernel.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit ca010d38da7bf05a4572a54c2c16d6d64a758c3a ]

atomic_pool_expand() may allocate the pool backing pages from CMA via
dma_alloc_from_contiguous(), but the error path unconditionally frees
them with __free_pages(). This hands CMA pages to the buddy allocator
while leaving them marked as allocated in the CMA bitmap, permanently
leaking CMA capacity on every failed expansion.

Try dma_release_from_contiguous() first and fall back to __free_pages()
only for pages that did not come from CMA, as the code did before CMA
allocation was temporarily removed from the pool.

Fixes: d7e673ec2c8e ("dma-pool: Only allocate from CMA when in same memory zone")
Closes: https://sashiko.dev/#/bug/linux-fdfc6e83-15e4-4980-9818-691b034397e7
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261026095423.966856-5-m.szyprowski@samsung.com
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/pool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index c7bbf32adeacf..eeac181dcc4f4 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -140,7 +140,8 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 	dma_common_free_remap(addr, pool_size);
 free_page:
 #endif
-	if (!leak_pages)
+	if (!leak_pages &&
+	    !dma_release_from_contiguous(NULL, page, 1 << order))
 		__free_pages(page, order);
 out:
 	return ret;
-- 
2.53.0


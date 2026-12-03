Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327089;
	b=JQAG7ZnJKQ0q+EVHYwdDUmVaf3JYKwADX4lbz912WjUJXTBvX9SEj631fRUQV6qCUkk9
	 qbWsHQjXg+osNmKI4EcFDXwe8Lm1KruysxtLCpPAAH4d8wIqLmXYdJmM9oS8zVbj2wL5s
	 D+KZRz0LkUnLvcTk5MbLAg0se93slu2qZWaSU8CbWgJkklaESIPQqbHoMRdt0Zy+KMcEY
	 YsqwFq598N00gKduHGuOQwweuFzxyL+4Mg3n5Qc4qKp4JyyIrlPHZai3CVGP6yn7QFMD2
	 VrXxxPgtN6dy37kulrMGKhR0mFlqSkEcFbjbztjUuKztz0h98OnOXc+nE0J6DQ/LAkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CL6gjv7i5mrQiJRIU56I+7YilgbaOHP3wC4s+lrEHlo=;
	b=q7/pYRnHnWH4sN62ymu6QG31yAAqlavfq8zSv6Hg3qmmZa1RyHhJQ91n22Bnw9lOPhST
	 MD9DMYn14Egi2nQNMiuN5SAY73m6RVSTw2ZGsa+sz5d0lBOroRL7sPr0UG0NEZJvMGDv8
	 K2E58NZ3v+4W/dsAevtGBUuWIl6BObd5NAp3Q/kszh4KouiqguAX71/qk0jdNMVBBbvdR
	 pHgYHS3+1cs4yUBIN5vaOqyUBqjO97JlkYTrV7Y0Zhwf3SYw0fKl4CYJ28xarlEOGdFgl
	 Q2/TjWdbM23XhPiNAhezNGPWXPDlWnj4QXuE+75g0R1ytN+TFynhO8m7jjLBS/bTuBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+teXYPP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EAE606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+teXYPP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8411F0092B;
	Thu,  3 Dec 2026 19:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327089;
	bh=CL6gjv7i5mrQiJRIU56I+7YilgbaOHP3wC4s+lrEHlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X+teXYPPKmklCjmprVgF9Zz/rXMMKE+0/5OVp/PPwubXla/aVn4CCFaZteaKVZQzX
	 CQijWEdebXzRv6YBXvCjxhT8UglbQErB6Td02vsK7D/XWPAg/va08xF/52+FjRPj2c
	 ooVLIKwEjSHlLNE+iCKrQgCVNktkv8SLS7V5+anUhdF+Mb8WnTUqoqCkrLxINpaTE+
	 DfLtAejycX2J0gvbLnIRlJMiaAmpDtTF7M9rwFvgeASBrsySi/ajyKSBd06ik0ocJ8
	 wzYIjZMYzW8rZQAFaE44ePT3n1jfip7RIwOv42YB65emeysQ3JHnE8n3P0EfZ6Cxm/
	 lvKvZqjckS+1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 3/3] dma-pool: release CMA pages on atomic_pool_expand() error path
Date: Thu,  3 Dec 2026 14:44:45 -0500
Message-ID: <20261203194433.674726-3-sashal@kernel.org>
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
index 47cd8c6df9362..c480d2224bbc6 100644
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


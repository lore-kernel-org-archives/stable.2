Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514841;
	b=BHrIAi04wUYfcCKkT/A2lPwOLfiuPD/uMMpd5/QJFW8VcojChIOBAqgzU6tblnFq2R+V
	 FKeY3bl6Us/CJPKnSmoh0cmY/MZB8fCj2rxB1fohqxUAlerjmvTJzQSW64B9sOjFzN/Mg
	 kWKVpcNQoIpv0IJv6lMOjM+8TTlqh7zegq+yNT1u2GuRQezhH5xotrirVQn2OUex4RHV6
	 xOI3liZOQbO2XjxpWscs85FWF4rgiYxnxEgkmMhi/VkPB33g+ZliCM/3ASgeRY1FY0c3j
	 NvtV+DxV/ykRZ9x1nBDhf/wkq/3M9YqA92UcporHKQhRJyFlyHBFU+AtMPMu8q/aIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DW/cBCqJTkkTbUwW+7FOKrpIYoFICu/07pTvFRhEg6g=;
	b=17rsLFW7hYHzOevUKKJTxcfjALNHgK1bz8jWZaeFlgPHCaACFmd81+VYInjMcWzMNZIX
	 grRCFAMpjshDjzyAF3gLhut85FEHbksYOKBlU8lbc93Is8mW/dl+OU+PlnB+3wn82QUvb
	 k8SVUqM11tLwC6X/os7ioE0l3FUATqA5xZLxMTyUSgTQRJk/e37Rxz0IH0DYp+4tvE6MC
	 MSGmin8qEEYnej+3IlzFbfJzjvw6nUNPrY7SY9nPtSHQgpiJSMgaBU0cwCGIV7eY1le1f
	 MiaHPpoMry+6OCDtKat9OFaQsa9HyyG3MzlRyn0Bl6QRxSq/BppjNk5JHPKP1WwdQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJTHTSL8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EBE606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJTHTSL8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FB831F01571;
	Thu, 17 Dec 2026 13:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514841;
	bh=DW/cBCqJTkkTbUwW+7FOKrpIYoFICu/07pTvFRhEg6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XJTHTSL8xc9bg0TQCDFjETwzZQaUXl/+yvD9+vuoXcWAjxG4YkQXOx68yO/+dF26W
	 B2D00HHVDO9D7M0fY2fbAUBiEpX8JTqMUKX93EI/ZyuHsVAZ82smh6ez9PEV4i92ED
	 G92ZIOuPtXwSqlXSNlFdKopM2obZfkItpPloIjYBA8R3HfM0sk/pVgqeq7HjjPcS7H
	 GS9DPK9DSRH8HdSR3R1AAU8k82iyMI3MT+ehPQbgAa5ALNwtfI8S+GR7MJ65n7QAx0
	 NPYQ6+41Ac7wdxS5Y27Qs9f5hoMs+yRnq+lnSAOJw31NSKqAu5y0Hrgd6TGIx57CYC
	 Ijseji0JTVAQQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dan Williams <dan.j.williams@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pankaj Gupta <pankaj.gupta@amd.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/6] mm/slab: Add __free() support for kvfree
Date: Thu, 17 Dec 2026 08:40:34 -0500
Message-ID: <20261217133856.2802590-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121625-compactor-unusual-9cc5@gregkh>
References: <2026121625-compactor-unusual-9cc5@gregkh>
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

From: Dan Williams <dan.j.williams@intel.com>

[ Upstream commit a67d74a4b163878a3c0537033ed1b20db92ebfc5 ]

Allow for the declaration of variables that trigger kvfree() when they
go out of scope. The check for NULL and call to kvfree() can be elided
by the compiler in most cases, otherwise without the NULL check an
unnecessary call to kvfree() may be emitted. Peter proposed a comment
for this detail [1].

Link: http://lore.kernel.org/r/20230816103102.GF980931@hirez.programming.kicks-ass.net [1]
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Acked-by: Pankaj Gupta <pankaj.gupta@amd.com>
Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Reviewed-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Tested-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>
Signed-off-by: Dan Williams <dan.j.williams@intel.com>
Stable-dep-of: 08de403f0d57 ("Input: ili210x - widen the firmware address types")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/slab.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index a761cc3559f29..f30f3ade52cf4 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -764,6 +764,8 @@ static inline __alloc_size(1, 2) void *kvcalloc(size_t n, size_t size, gfp_t fla
 extern void *kvrealloc(const void *p, size_t oldsize, size_t newsize, gfp_t flags)
 		      __realloc_size(3);
 extern void kvfree(const void *addr);
+DEFINE_FREE(kvfree, void *, if (_T) kvfree(_T))
+
 extern void kvfree_sensitive(const void *addr, size_t len);
 
 unsigned int kmem_cache_size(struct kmem_cache *s);
-- 
2.53.0


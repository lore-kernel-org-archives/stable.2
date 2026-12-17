Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515513;
	b=ShvuuK+DAcjMMGJ03Rgd7nM8g0UDtF9Bw7SMg58TJqhaSQNPsY7Bv736w2+idBMuSGIe
	 hD2yjlwEILOwWep6F3rvZqfsGEr/BMip4iFPooSlPif6TgzLlsUwZWMf3Fy8/al17l8oB
	 6XP/4yZDiX1gluOYfkqK9Tcbm63FbFL/tD95WZfbukojepQL3JLhhqhZWAwdC4PUYhvLt
	 W55a8Q55A+147T3TXylG0xcRsl697tiJejIv2VxiOEpIMZJrHDMqW6M6++agv0p3knSom
	 CdZEpOOQJbmfHMTc87d+EgfUB4N5MM6pZZKJfjpXqotzIxUvFH011c0WR/H8Tst4aRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F4UDLF04y2WbpJ2cEPFBRD/7aU3qIBvQ/rNUTj6mcQ4=;
	b=4nvYZ+iqK6n1SfsB88FpV/flkW0rHQgBiuZUq48a4qLcnzdCDU6U3ZX6wz1OFSxpK7lE
	 jFbzT9Bs0rEaMr5ZQe0jawX59ZtclBfD7+P7OQuqEAbkXPmsfbD4zrbVEi2yTO74pfsnS
	 WqWJXnAyNZBXolGH4ADH2kcjBSN5zgJjSmLjSw2ENSDXAh2/ACRED+Gh/A34bjCAg/fB8
	 yNp10F4wvgC1C6dgVWzY02doFyfASBVm/HCqvcvn/YBsGuFm+vIPbh3LVtQYhY7x8Anwl
	 zCx89hR8syqNahtboKo3i1kgwBiQ+IfjsX8vlK5/XG1a5rMD5sAN5sq7zz5N4Ljr6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5yDGW0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E82606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5yDGW0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3258B1F00936;
	Thu, 17 Dec 2026 13:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515513;
	bh=F4UDLF04y2WbpJ2cEPFBRD/7aU3qIBvQ/rNUTj6mcQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d5yDGW0dEbzYIwCvR+4mEXT8dX4W9JLX6voqickA6KnTwhKMTdL1WRKcloq+pS+Ds
	 zMBbUvqJc7dOx7WKZodBs8PLKGLTv/RcwAgYDZnOYKB/7OtshR28UDkoc9vH6nXByy
	 NSCnaSXW8Y/VzIgOPiJlEe16+DR5jwHRw8vl7qNiIjgljITdK6DSCQSTEOnuMnwmqV
	 wWmxM2Xo7wMhC1ceH6qdkhQ9fJL5TeH+PZNmHxWrvLynxYThgxSy1mZR36OdXyGvwG
	 ByyzWU74kHzB4G5zYKr16YhoqSRsUNiXpFS25S07N2PiOcBvrrMhjDGDKTXaiyuWLC
	 o0/w2JtlDsH1Q==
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
Subject: [PATCH 6.1.y 1/6] mm/slab: Add __free() support for kvfree
Date: Thu, 17 Dec 2026 08:51:46 -0500
Message-ID: <20261217135004.2826208-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121626-fester-plenty-318c@gregkh>
References: <2026121626-fester-plenty-318c@gregkh>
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
index 0abdc47ac72e8..4326ceea27456 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -742,6 +742,8 @@ static inline __alloc_size(1, 2) void *kvcalloc(size_t n, size_t size, gfp_t fla
 extern void *kvrealloc(const void *p, size_t oldsize, size_t newsize, gfp_t flags)
 		      __realloc_size(3);
 extern void kvfree(const void *addr);
+DEFINE_FREE(kvfree, void *, if (_T) kvfree(_T))
+
 extern void kvfree_sensitive(const void *addr, size_t len);
 
 unsigned int kmem_cache_size(struct kmem_cache *s);
-- 
2.53.0


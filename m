Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379237;
	b=pSntLBytNTkhMKerulgAUSKUUatK10ya+col1SXPqkRrvQzP3o+nGNdsZjeEzmSYKTLu
	 JMIA79+FShtw62VWxp6qUeLchhOC5C8N956h2abhOuAN2NRHEMbim/weWmtjdBAHGWvUb
	 EV7Zm6dXsKbyQL4w1BRgDDfh8QXiG6eBf92ayQeGS0SXZSBiG9g63kjUbptabJ+lk9/f+
	 NBZDZMfUoQ4oXYvilTNCUq0G2Oa0MOGUXiVhVGDDjiNmnomQhIOnw++U7ZgNJaFLELsAp
	 bSd5kCY6B6pLAdsgCx5g4W+iPqO2lW/NPJ8cOWe8fEBVAJ6xLIVz26mvBdLd0L+4T+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8IW4ZcOhbxSCl+pEXC0k1B0KNoHwL772lBxDBUhuozs=;
	b=Paz9xRfP1Xyjc3hmwqWiFKL+TVwBBLvkRXMMLujFNDB4PLH862N9M/GE9Yijs8cyKrlQ
	 +Aq7ih/ramd4DabfFSwU3LHCedws/Vn6OnDztewNfFKfvVM1r9kJfQkzI+oPVFmCdfWEF
	 6222WZZc1NN17OigAxOaY1+Asi9kztMd87yfCSK76wUcUGz5D0tWD/c0GL8OWkqk/czuC
	 9I+RQqJY11sdBkqyHbzXraMJyeelplIr55vPxoAActrFSPsl12OBTY7TgoG6ljjhdT8f9
	 LTPbHy8XAfiYJn0gIYy6LZPFvut8Y43KL256ekr9fOZbXv5HUyQiK+gH75hv8awvWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWrRJKjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EA2606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWrRJKjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9901F01565;
	Wed, 16 Dec 2026 00:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379237;
	bh=8IW4ZcOhbxSCl+pEXC0k1B0KNoHwL772lBxDBUhuozs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cWrRJKjP8YCowJz1bVnfOO9p8XeeKNSVDqbefH4MAKl1+neRsyvzk/MOd01xWiQ5P
	 1wXBSCFastU0WGlryeKUtdUcXb5ISwcPgD5ebuv7TCZHZIcxw6JYmJZKNxz8N1QHyf
	 F1W3ZF6zQ5jlI85VIjpoUCFV47OM0SRhOCiOo78/U5GYixIsnriS3pneyk4kRtB6ST
	 fvStQ1Fut7JNKwmPp9wFBUoR1HG6PpsWgyns8ArZEvWBIpxOB4nUC3ADK306uRqFQu
	 P8HO38mUHRYUuagtIMRch8hlcVmszrHHoKtkwgCxH6qYnpbZCYodxiIPmF5anXiqEI
	 I3umYrjuhN1JQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] drm/i915/gem: Use simpler versions of min*()
Date: Tue, 15 Dec 2026 19:00:34 -0500
Message-ID: <20261216000011.429474-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121516-appear-slashed-4526@gregkh>
References: <2026121516-appear-slashed-4526@gregkh>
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

From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

[ Upstream commit 7536eb9ea9058ce0dbcce7c862e586c2034a4c6e ]

Instead of harder to read min_array() and prone to mistakes min_t()
use min3() and min(). No functional changes intended. The types of
the values are unsigned, no side-effects are expected.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andi Shyti <andi.shyti@linux.intel.com>
Signed-off-by: Andi Shyti <andi.shyti@linux.intel.com>
Link: https://patch.msgid.link/20260825093552.4088094-1-andriy.shevchenko@linux.intel.com
Stable-dep-of: 30a4416d49b0 ("drm/i915/gem: Count mapped pages in a folio")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_shmem.c b/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
index 80c90a4d02cf3..1f3e5b6cd1cc6 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
@@ -153,11 +153,8 @@ int shmem_sg_alloc_table(struct drm_i915_private *i915, struct sg_table *st,
 			}
 		} while (1);
 
-		nr_pages = min_array(((unsigned long[]) {
-					folio_nr_pages(folio),
-					page_count - i,
-					max_segment / PAGE_SIZE,
-				      }), 3);
+		nr_pages = min3(folio_nr_pages(folio),
+				page_count - i, max_segment / PAGE_SIZE);
 
 		if (!i ||
 		    sg->length >= max_segment ||
@@ -168,8 +165,7 @@ int shmem_sg_alloc_table(struct drm_i915_private *i915, struct sg_table *st,
 			st->nents++;
 			sg_set_folio(sg, folio, nr_pages * PAGE_SIZE, 0);
 		} else {
-			nr_pages = min_t(unsigned long, nr_pages,
-					 (max_segment - sg->length) / PAGE_SIZE);
+			nr_pages = min(nr_pages, (max_segment - sg->length) / PAGE_SIZE);
 
 			sg->length += nr_pages * PAGE_SIZE;
 		}
-- 
2.53.0


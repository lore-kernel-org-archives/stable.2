Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380187;
	b=DqRM3KBquAJ0Y+WRPq6S/eKCrbwlUYvqSma1f3o7VYkzl7SxB9Hu6tzflo2c6HucpuER
	 hjpcnSHHUIQB7/B8i28WXmHMHEJSlHKRzabqyNhsEBAZXtne0e7CxlmvfcDioqDI0S6ZI
	 cQAgZmwgfcsww16r+x/XKg0ztXC3iTuy9fT3ZF0uYnrm0rjYVr19baiqY8n44u2dzMbX8
	 d8b/0GFsba753biKTflIWg/mQMqRbNAOBncUO0TtqphRYU8YvsSaQb36NDp0HPj/6Z/eR
	 SSfpFYKMWH3DPbiRpG6x6eqD1lYec/C+GElDoEjR7p/lUR0Kca2xihMJqVN6dFHbr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wMVX22/qbwbO+2p9gwhE8iY+jklk2+sCZQrDHubAqnY=;
	b=etdjA1zRJKhD0vDcTMuuvuMK3cA0HIqdMjuZg7jpx+DoRStVpKWfB88ZGFj/oFDEl0ZO
	 30UbPzmS4VX9PrwuA7DHWKajmNRZ2EbrUNdhsAYMzyttyCA3JKTAwk03HE9GwPO7ibh9P
	 b11maXMhAGG0T+AxTz3aoskYlS4iEhkqApzHi2ZDvsCehUY3DY/O0PWdb7J8IKMBGgtdz
	 l/M1ONFW8fr4bORuEsnxZoPtWjGQRffslqUd4VXowUr2TLm7mdGxeswrinTScvtDYFxeF
	 4wA9ui34cEjfPFcwESAy1yTiUfIQ99PcBi/fbpAVhWH4e9uW+cz84LcKVEp7vDL/1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyfBwFeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2D6606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyfBwFeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1315A1F01566;
	Wed, 16 Dec 2026 00:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380186;
	bh=wMVX22/qbwbO+2p9gwhE8iY+jklk2+sCZQrDHubAqnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oyfBwFeQaIOHI6TRj78O3cMiBGsTNlfV1ViBwOj6jj9vXfRSp06ZZIg7/k3Sqm93c
	 DDOhABUGd0p9XH+/ZFuTB9Sk9wQXlKuhU0E66rUBgpR7ZkZi79EhC5QWHZmUk9EgYb
	 nYORlZVtJCDPhNN4iusS+neEe0Ziwz9HYpCpoY1GzNX3anOfl7Uyp5cCy/hAERoHlI
	 zdcdUdx9nUtqHgmtOTHPXkbSMucZkFFS0lYltPz8CmMmrvJ51VdGVJUa1AzsW5UaGy
	 piZv0lYgZcxNjbTYaVLUR7pbIEJ4bWcNhwjyzVhMvCK5Yoo3eDD9khq0Vjc9kJN5Lo
	 orBiZIRK0Q3uw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] drm/i915/gem: Use simpler versions of min*()
Date: Tue, 15 Dec 2026 19:16:23 -0500
Message-ID: <20261216001611.751812-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121517-charity-bobsled-3ebe@gregkh>
References: <2026121517-charity-bobsled-3ebe@gregkh>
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
index 983ae56f216d9..159c8e092d81f 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
@@ -151,11 +151,8 @@ int shmem_sg_alloc_table(struct drm_i915_private *i915, struct sg_table *st,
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
@@ -166,8 +163,7 @@ int shmem_sg_alloc_table(struct drm_i915_private *i915, struct sg_table *st,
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


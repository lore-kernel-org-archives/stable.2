Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379571;
	b=D9sxHFiEVblkXgz+mWU/OA2DUExHvj0WxbmLY4Y+s+aFBznN2spScjBDqu7s0Ef9spHL
	 +jGCCWLVyNkiNDLRmhiiIxVk75VUzEuQNYZJYqmd+UMB98WE8DZ3IZttuFihjlxN6IBOH
	 iwS518IrOxD886+1JZlL418DJfuY1hmNduzM9Sb9GBg//PE8r+uAb/mWPa/lWEF2EHQxw
	 Z17MQrh6dSzkGhOFbSMpE3ClnSXMnzTYJIZ9MTtX0b+hlLfQw1e3rfWdN/Vt5PLLJs5Do
	 QCIf5et7BIBVrKxwsB9FfEya07/bo+QrINF/FK29tq/YS0hwz69fH4YUkWyRgOVqOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6K4iRbCF0gU4NWSVcN6YPIikdZ9KxPHWby6adfIWhyY=;
	b=n+kqQSEvuD8tnDMPHmjnf1EZ4GqRjNGEtkBwreUwqG1AK2yDSUBE+XsdiGMXOlth4Cj2
	 SkxveoCS2gLqBxUszLwwox0ymDpE6MznY95i7WWw7MFflVcUU0o1sEOSJApQU49qsB7Oo
	 yQU5T27rOhr407/0lGRbGyjp5Ygpmsfe5IbZ8EhfSpy7Hkdq5dpCKPGE54onQtEVMrWbA
	 K00QecLCS90xvLVRUW0Zf5Fc7EUSnE5eds5ZRM4MGdN3sIzhEKB4ZXHJ6WTw0VTS3UA3j
	 0TXkwa7fv7I3Mx2gvoOpVKRUcKYsfUX0l7l0VElKcXaKWcdSQDRiev5KSnFHHA02uGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2AFCqk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B58A606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2AFCqk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573761F00936;
	Wed, 16 Dec 2026 00:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379570;
	bh=6K4iRbCF0gU4NWSVcN6YPIikdZ9KxPHWby6adfIWhyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e2AFCqk4FWbID2eH6Ss2hwzX2r7qUFqo/fs4yItQg6y9198T37HTWnX5jQxSMEGdn
	 7sSjOviK4ZK0i6syEfKJJnvjpjw62VhA3uL06EfFOU14TN5Ul7v3zmE3avrlUE4tDL
	 6As/oU14y0zfKa7pbxwHRXLb2c8L0YWD01Yp1onFPDPybE3I9b+rBJDqFuPFDzixty
	 C+FfgqmLFMFt1zamuXddse3ZyyGqSQoJIzgUtsoYySHcGPBE5N2zQVc04zi1tkcgW5
	 FZ4WRSJ9HkRQl+ozvar5EX7HXV0Izv5yIMb4Wb9Pksvv7e7ani0AKVLcdEj4mN0F6V
	 eNux5Tj7c2wGg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] drm/i915/gem: Use simpler versions of min*()
Date: Tue, 15 Dec 2026 19:06:08 -0500
Message-ID: <20261216000553.537094-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121516-haphazard-playmate-4849@gregkh>
References: <2026121516-haphazard-playmate-4849@gregkh>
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
index 57f1f3b76d5b1..530bd0c248474 100644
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


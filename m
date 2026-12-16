Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379874;
	b=DnncXZBAk4DoFD8EcRValdges7lNjTd+UK5kg3wpMLQ+3b/f+LtPcVM1pvnOXtEF1NKH
	 h/D6tkOstnUV1qohZtqXqVfAQdlIOFc3ZfaA8ArwD96MZjK+3t8bLisn1oQH8cwXNY21m
	 8S/f64DWIr6vdiUd9rk30MbrkTETJgnCzXgAUl5Drcjk5aig9TZSvTKvIPUM8Ub36WCyA
	 sdXxtGWCxgbCcUfFXXZKb7OfZ0TaUTfWRq5q5HF5kPUMDrkhyVyaCdk4J0HN5It1r5xVX
	 57s6qxRhQMwlsOghkXm0M+8p5U5cXa30DHAkvqFhsdqo29W0gAqoMcp4tDQK2keJZmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xNdGLEQpBa17wqVcBU4UfsMJApdbwSYP5NWASW/v6L4=;
	b=AKCh1moFvsfhXAgm/8FsYc4pre185/cTF4xl8h0mRtvlKT8PwDBAJ8xwoEOXyMfpA0DT
	 f7qqr5qCzX1DaGF/viQUBoSLPsefn+nXJw3jnEOZAbJdTBjBwrEp4bk+HzQSNF1jhwZOU
	 LRnJjhKN5X2CFuRpcpJcxVRFICVnmJB3RK2FAwno4HTAyKVAqGPIrHwL+xhAvFIuRqy/o
	 k8xVpzmEOZNHXfpJA4G6wE261PjkXKoahI/nMl0kJ90gg6vnBGwHYxxrIpVsneFQTLWkM
	 LR/D1skbP1kBrk4F0jHKPgoIWBVzIVyvwjtWDOkxvNgJFThflVWDJINCGezS8T5OKHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqaqLMLQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3D4606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqaqLMLQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D473A1F00936;
	Wed, 16 Dec 2026 00:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379874;
	bh=xNdGLEQpBa17wqVcBU4UfsMJApdbwSYP5NWASW/v6L4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CqaqLMLQmDnJdHCh9lUaxonuouzv7HCquGeq0gbfi4MeSRyYJGT17LK0qd1FalZeu
	 Mvg5oYMcF8dE2h29E7obQDEZP4i32yTfZuK/thVPSfFqCU/6K1m4NhTxVNzhQw+ICf
	 RUx0vyoXIsiSwRcPiTmUCJgvgBcWkjNTGgTZPgi0XiEDgr9BaYKhYBS+FkpQ4T0sQ0
	 vVm0gFBQeb0/5eEuFy2qcpiherWDX/au790/l8lK0LFCIbaqwBORoJO0cv0slfqhbb
	 aR4VWjgKUivqgdZj9L/A9RM0aQy+VM5P8dRfBo/PO8oGqhCb1MYKzDsrkU77tH49i1
	 ctWV7G2EX5/HQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] drm/i915/gem: Use simpler versions of min*()
Date: Tue, 15 Dec 2026 19:11:11 -0500
Message-ID: <20261216001055.657049-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121517-pasty-multitude-0943@gregkh>
References: <2026121517-pasty-multitude-0943@gregkh>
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
index 868f2b786cb13..86b3ad1a4d198 100644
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


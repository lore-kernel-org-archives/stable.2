Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948436;
	b=FuBKWAXYShaxGZnT3FN6mqbn8kDzsSULkrAyCvPF1G5OQidZFO5PyOxQNqs+alkuspgr
	 nvGmCkFvX/dXNgIXH+1P9S7m34nA5lzYRliU61cRiOniwJRsJY0wrUvZSwm53pceYsCLB
	 NPAQIfSYoiKjTn8tz1e/+novATlzM3dSabQiC+NtXaWdPT/wCbnNlT7cuhiqoErAdaXWQ
	 erKnG36cCfCRSGA2wnW0aZYoavO5LoFc8h2seJlKoa7MHFsLKnZsUj0yozJWusP5JXKti
	 HlTuR0Vrwp6k/HVPpXYhYumSl7spQiVyCqUzIQxi5EQ52LH4y1WEN+yoyWXJHVGb3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
	b=LBO++jchjERrSo67N65VrraGtjR/qQel7C+STn6kDocrdUCKqXjrSqkgUIdvgGEGmIeW
	 /6OEckdltXZi0941b1bIKk67gmlWdzuUAldVUuKzVJ3VJnlBg2Ftn3H4Qte1at+SdgGug
	 lJD4fqz2szgtF0MQ61M/5tKjSBA7Ys2DHEq+QYwEIsJSqOXV6SEyAf7xXvgp8gnjM7lpG
	 SjUiCBPBXm+M95gm1VGfgscdVZBmvnWJIMmFMuK4CWqSgpGpN6ax2w62sIdx8SCLMml09
	 r2ptiHxdV6PxEvr/ZVSzBz2gOhBjurd6RRg6PFAku5OI8KWCPD5sM+e4MXLjLfWDl+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y7RABQOk;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5C9606A331
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5C9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y7RABQOk
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f09190e85fso500615ad.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948435; x=1797553235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=Y7RABQOkGamyFs5x6emCqexRwN7pAWXNEwhyodpwUU5IFKkOpR7xYfPGxAdqumUyTU
         IYmXGfd/TooD0Gf6yBVz1AR/BaeFMOqLZVSSrwpdq/bgTLmpNQsS9JptYUIFCCzCRLha
         4FS2nyuvuNlfpun0RFtKJoAi6QeOsQKM+vc94=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948435; x=1797553235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=oWzjb5YKjiYrCbj4rZ+W+ut+oYhrPJMcJokZSP1CoqMEt/SltFzBqIRzkZWcz8WRA3
         egA44oWmKioDW/ErJDZSUtm/8l8pE3JaTIfR3aCvXppXe6IwJ3duf6aI0MzLUro1wTal
         wYsqKNx+BEQVq6RxSm9+Gf+uHrGthPSFyQcwGZcchO6KDPyjNb0Zr2YNjkfgdasNk1PD
         vQvJkL/0/bGajYdqvKfLs1b7++Z1zn3BbEPfieBjurKbFRwSZmo3gIlMGhkzyA7ijzvK
         aEIVUIKpHO/MKr7CxYhhltTaVS7mBcIHrtmZyq2+ef6JAMiqYC+n8oRLdCI6UPrhsJue
         dxAA==
X-Forwarded-Encrypted: i=1; AL+hErFyYaNk5kwnEIAXb4OfapzhKvLMCwXQSoMTA72z9RNwHNmRrx+MN3cxt7Vo/fVswDyLhq2llEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY9iyERvfWqeyuvy7WJldL5oDdn5tX2DwVDRm19NVRhP+e71Y+
	KDbzPXtLz4tXWGTm0VMce73skGoBdM49Xuc1f/yCLUGOTmZnfxHkWU1sKr3kcZ9FTA==
X-Gm-Gg: AZFdTZdhUe+MJ9V/BFmbOWLy4uXgZnz8dXDIFOAkU32c4/UTyjb9C1XJbtVHktzbj0r
	mfBtdFXtfdj/t5t4QZNrXHEJ9EDp7TddOfDm5QJONtlx6px+DH0Wt6MLSpWLt6Y/FnsS853/Nlx
	H6FzspJKJUAiD1jUjaGvkZwWbVtUP4D0L52JauokEkuO/P4ShnyKHWVo5oNBWC6YFrPcyvd9iBx
	3FxBk4Y2ZdfaiIwMHrwxAWqJcEtdsFsTeEBBPgMi0gG2zW7ZmwLU6yMvqDn7JiKQnzRFy4PeL6p
	Mj5SU+VWP2CHfrS6ZRzAor/RqYGlEYKQAtL1lo0367hEXRg+GhInzdo3Rbd30v1+tMZqJRhHFC5
	tC4kw/q1vy65ITJg9N+ZuzeHQOklpWIgSl1mgRZvilFZTvnmWPSEO5WGrK6Qtj/VGL5g1RQCmHs
	REW2ldzCGYo8KkNYC6geidekTE5I68bUInJl1xUFbKC5bUSDmW6i9WEpTHjpNsPaINDm4Boon3x
	nV0FTruNcsNgLwEA5pAsS0EBcQn0emDDd9ysQWJ/kpUt2wHQHmwREoek2saUm1aFFctDinqZAWm
	pSt4Xm2GJINBihWa1AxuMfvoJqDpxUDfKtpRb6qS3QkeDHzzsROMP2nWKv9/SJGM7AzCpSNBrYK
	RHN0aE+k1p0NOyUg=
X-Received: by 2002:a17:903:41cb:b0:2ef:c13f:5e78 with SMTP id d9443c01a7336-2f47d28632fmr12530575ad.4.1796948435379;
        Thu, 10 Dec 2026 16:20:35 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d99247bsm3259685ad.40.2026.12.10.16.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:34 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:26 -0800
Message-ID: <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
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

Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
non-movable user pages also skip tagging on allocation and poisoning on
free under CONFIG_KASAN_HW_TAGS.

Pages that userspace can map with PROT_MTE must not carry an in-kernel
KASAN tag. Otherwise, tags cleared or written for userspace mismatch
page->flags and trigger false positives when the kernel accesses the
page through page_address().

GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
(runtime gigantic hugepages by default, or any buddy hugepage when
CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
false positives, as well as the same mismatch on GFP_HIGHUSER shmem
mappings.

This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
allocations by skipping per-granule tagging and poisoning. On an
Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
/dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
close), and an app-loading OpenGL benchmark improves by 15-23%.

Trade-off: callers that access GFP_HIGHUSER pages through
kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
Generic and SW_TAGS KASAN are unaffected.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 include/linux/gfp_types.h | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
index c1331bf0b239..f4c2a9f9cd89 100644
--- a/include/linux/gfp_types.h
+++ b/include/linux/gfp_types.h
@@ -376,8 +376,23 @@ enum {
 #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
 #define GFP_DMA		__GFP_DMA
 #define GFP_DMA32	__GFP_DMA32
-#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
-#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
+/*
+ * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
+ * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
+ * free. Pages that userspace can map with PROT_MTE (such as anonymous,
+ * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
+ * otherwise userspace tags will mismatch page->flags and cause KASAN false
+ * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
+ * allocations.
+ *
+ * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
+ * pages via page_address() or kmap_local_page() use the match-all tag
+ * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
+ * Callers that store kernel data structures in these pages should not use
+ * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
+ */
+#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
+#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
 #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
 			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
 #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.987.g2ec0ab4260-goog


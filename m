Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750081;
	b=2aXP+k4Li7Zi1TuGWGJ1j7hg4OjJguNSFwYo2so39GRbC0liKe9qnVQYuTbWfrLsIxv7
	 ZuYk3FeX0zpPNk+Z0RqqIdKF1vAR7uK1zr5rpv+cVujWBQJW6k1RD8fOdNFifugZrDpl6
	 aynGLhKctdP5hc23EAEIIEHXCkq4MvjUNev6ZZtzCgC03Yk+hcU4oZbPwQjaSUeT0/4Q6
	 k63iLlwkSJPXiPq7WNStlVpev4micAG7sy6ISTT2gsqu/wlCO7QBC+tWeON5HQPXuEv5/
	 uRGj/ACoMLQ3pW/YmjNPIG1or21n6/mDhPvBnklm10LomXKbZmaKewKvG1EzJ2LxuJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RNfCt8CmkU7XIxNEywWQrJMKnMM+eM1ULwWl+SP/gIg=;
	b=DAT/WNSwvJYdlB5HIfJLCwSG1l8DX6NMFcj5rdpb3JuhIPVHVGfu1kGpfG4acx9VdzHE
	 uFA3Hu/QnHxLAzdpj8ix10RrEYcMofkQoyUlK2BGnAaL+Yr1+b7rG8rg8vPO5PMSIsfx2
	 b1J93DmMAwxtDlpvRK7XjDy5l/ihsJyrJ52gUxqxmTDsAcPgBHPNtKt+UF5UFtKp/z2xo
	 ZY+8I9lc86d9Badjprb+cpNJkDFsxdVBJ0ucXqyJ8lsT5mt5WLKy2FNhKiET8UMq3LYhr
	 F1/tMMMQURKWmAwGSX944D0y5+hSYy71qnzkoGQjDvK675s4jHMTb0F+VgR5s38ByGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ2ipoOh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C13606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ2ipoOh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411CB1F00936;
	Tue,  8 Dec 2026 17:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750081;
	bh=RNfCt8CmkU7XIxNEywWQrJMKnMM+eM1ULwWl+SP/gIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LJ2ipoOhlAXUlcTxVrvQXQjuXdgv/WFmpuiyD8fbF98npa3br8LANpFHR8piBOD7X
	 lMdtNktzAP3ezOdw5Rxz25cm/alP3M7l2ICMyn4rtbzaI2CJLfvNcDT2w7AK1XH7d+
	 nBjbSE1EqgZoO/zlKqS06SvDZIT3y0NTb5G69W7e55WLLWVATXl77NRvvkaCpmplL+
	 Z0p5iahFZRGzQFSYJDcP04E/kYTISanW0ukuJAPT3dPKTADTBaMIMIhOdf14/X8Qcl
	 cvNIce5P7kf2mUY024tfgJdevD2i5iyzL3HuXj1nTaZW/huAizCKwfLs/LsWGsknpb
	 TZN7MibdQ9z3g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@redhat.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <zhengqi.arch@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] mm: vmscan: simplify the folio refcount check in pageout()
Date: Tue,  8 Dec 2026 12:14:36 -0500
Message-ID: <20261208171428.3083170-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208171428.3083170-1-sashal@kernel.org>
References: <2026120724-zips-flakily-7425@gregkh>
 <20261208171428.3083170-1-sashal@kernel.org>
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

From: Baolin Wang <baolin.wang@linux.alibaba.com>

[ Upstream commit 4f8961b29501f40a044bba56f61cc9b7e9bbdf94 ]

Since we no longer attempt to write back filesystem folios in pageout()
(they will be filtered out by the following check in pageout()), and only
tmpfs/shmem folios and anonymous swapcache folios can be written back, we
can remove the redundant folio_test_private() when checking the folio's
refcount, as tmpfs/shmem and swapcache folios do not use the PG_private
flag.

While we're at it, we can open-code the folio refcount check instead of
adding a simple helper that has only one user.

Link: https://lkml.kernel.org/r/4cbbec5bb92397aa4597105f1f499aabf7a1901c.1758166683.git.baolin.wang@linux.alibaba.com
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Acked-by: David Hildenbrand <david@redhat.com>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Hugh Dickins <hughd@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 4436e171b0a4 ("mm: vmscan: allow writeout of swapcache folios without anon mappings")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 35f028b9fa762..d67ca39cbb431 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -474,17 +474,6 @@ static int reclaimer_offset(struct scan_control *sc)
 	return PGSTEAL_DIRECT - PGSTEAL_KSWAPD;
 }
 
-static inline int is_page_cache_freeable(struct folio *folio)
-{
-	/*
-	 * A freeable page cache folio is referenced only by the caller
-	 * that isolated the folio, the page cache and optional filesystem
-	 * private data at folio->private.
-	 */
-	return folio_ref_count(folio) - folio_test_private(folio) ==
-		1 + folio_nr_pages(folio);
-}
-
 /*
  * We detected a synchronous write error writing a folio out.  Probably
  * -ENOSPC.  We need to propagate that into the address_space for a subsequent
@@ -693,8 +682,11 @@ static pageout_t pageout(struct folio *folio, struct address_space *mapping,
 	 * block, for some throttling. This happens by accident, because
 	 * swap_backing_dev_info is bust: it doesn't reflect the
 	 * congestion state of the swapdevs.  Easy to fix, if needed.
+	 *
+	 * A freeable shmem or swapcache folio is referenced only by the
+	 * caller that isolated the folio and the page cache.
 	 */
-	if (!is_page_cache_freeable(folio) || !mapping)
+	if (folio_ref_count(folio) != 1 + folio_nr_pages(folio) || !mapping)
 		return PAGE_KEEP;
 	if (!shmem_mapping(mapping) && !folio_test_anon(folio))
 		return PAGE_ACTIVATE;
-- 
2.53.0


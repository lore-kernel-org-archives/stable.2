Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972386;
	b=p6g0E7mE+WkAws/sk1dVlLlwbu9nZ2zO/9EitkFoI9wJVrMrpoyuCyS6bgco1MSp+MPi
	 7q5Li2dEnQSlygtR8PVyFFIVA9BiqqSH1SIyTTTnNOfqMsNZ3w1D32zWWyaaBKiwGSTU2
	 P1OVRh0IVSi/uykSfS6lE6HkZ+dboXgvMnDRagp9KfNjk1BNW6FINt2k7JIuimyLnw5s6
	 USNJVdAm/6Rxi3t1ZyMf9mmHw1RTocO6zVfYIl9mhvDjipFk2I+ZRtvFNSTR+xgbDSwFx
	 2pGSgeorBcUX2qwi9yJXHenGr2/LaKlpDZU5+NWRziDx0EMRRAD50u9iNkvWBv2P9KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972386;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sYBd8tASAdZKUp/+8192fo0MAb8Fze9QasH2A4jWIO8=;
	b=VM+wFYz2K7/dZrfakqOnUGMZ5mrK7+PVa9nQLKT4xz5DgJM7A0ZlV8KSRTq1KznpC3Q9
	 fFCVtjOXVtwh4oJwJ3sWC58/xllpdNbtXjiRPPoxl4zklG/qkhKOD6ZSAggLAIhWYPd+m
	 0VCPQZEXActCphIsdTSlJMl1bAJHAfNMHiMu/1daC4Ay43ylDAjwzkhvUHHUFOIT3xSE9
	 lTpPAo2qt2B1VTz7AcwqEnfvwDZfD0QaHqaME8A/Lz+1YXssP40GOulmT4c+8LJJilKkH
	 pVwEiVotaYY9GKJ5ylhHZKiKBKHiTER+242uKLtNfoGwsXiaUvGoqsCHwQCoSGld1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNAuL0dY;
	arc=none smtp.remote-ip=91.218.175.218
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CC4606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CC4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNAuL0dY
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=P0Jv63BcJJhf/Cy8srknQwX9epcb1YDwgtFPcG2h2N0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797972383; v=1; x=1798577183;
 b=FNAuL0dYpi8JkNg/RARn9SdfU2WJGxBJCdSndSJ40eImXhSorvzs68ybI4crdgxLL0gidsKc
 LpF1hSlGJHdbJcOTkO1Y7nOut8sRhcFugzRoEPWj+lAeJ8gL6lqufrEYZ3YwNhCgxpmIwpa5gbd
 G4yvtA3BFufmMK7IN4qlNvSw=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0102d67b1f525212;
	Tue, 22 Dec 2026 20:46:23 +0000
X-Mizu-Trace-ID: 0102d67b1f525212
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Jan Kara <jack@suse.cz>,
	Pedro Falcato <pfalcato@suse.de>,
	Meta kernel team <kernel-team@meta.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] mm/vmscan: skip buffer_heads highmem promotion for DMA/DMA32 requests
Date: Tue, 22 Dec 2026 12:46:12 -0800
Message-ID: <20261222204612.2401034-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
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

syzbot reported a VM_BUG_ON() in gfp_zone(), called from shrink_zones():

  kernel BUG at ./include/linux/gfp.h:137!
  RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
  RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
  Call Trace:
   try_to_free_pages+0x2a0/0x740
   __alloc_frozen_pages_noprof+0x1057/0x31e0
   alloc_pages_exact_nid_noprof+0x32/0xe0
   __dma_direct_alloc_pages.isra.0+0x34e/0x510
   dma_alloc_attrs+0x1b9/0x3e0
   comedi_isadma_alloc+0x331/0x620
   pcl816_attach+0x909/0xb30

When buffer_heads_over_limit is set, shrink_zones() adds __GFP_HIGHMEM
to sc->gfp_mask and recomputes sc->reclaim_idx with gfp_zone(). This
is for 32-bit HIGHMEM systems, where highmem page cache can pin
buffer_heads in lowmem. But direct reclaim keeps the zone bits of the
allocation, and __GFP_HIGHMEM cannot be combined with __GFP_DMA or
__GFP_DMA32. Both combinations are in GFP_ZONE_BAD. So on
CONFIG_DEBUG_VM kernels, any GFP_DMA or GFP_DMA32 allocation that
enters direct reclaim while the flag is set hits the VM_BUG_ON(). Here
the caller is comedi_isadma_alloc(), which sets a 24-bit DMA mask, so
dma-direct allocates with GFP_DMA. The mask passed to the page
allocator is valid: prepare_alloc_pages() and try_to_free_pages() pass
it to gfp_zone() earlier without a problem.

Without CONFIG_DEBUG_VM there is no crash, but gfp_zone() returns zone
0 for a bad combination, which is ZONE_DMA on x86_64 and arm64. So
while buffer_heads_over_limit is set, direct reclaim for GFP_DMA32
requests skips ZONE_DMA32 and only scans ZONE_DMA. The allocator skips
the OOM killer for such requests, so they rely on kswapd and may fail.

Skip the promotion when the request has __GFP_DMA or __GFP_DMA32. Such
requests cannot use highmem anyway. Other lowmem requests are still
promoted. kswapd is not affected, because balance_pgdat() raises
reclaim_idx directly.

The bug dates back to v3.4. Commit 6b4f7799c6a5 ("mm: vmscan: invoke
slab shrinkers from shrink_zone()") hid it in v3.19, and
commit 7bf52fb891b6 ("mm: vmscan: reclaim highmem zone if buffer_heads
is over limit") brought it back in v4.6. All maintained stable trees
have it.

Tested in a VM on next-20261221 (x86_64, ZONE_DMA and ZONE_DMA32). A
test module filled ZONE_DMA (or ZONE_DMA32), set buffer_heads_over_limit
to 1, and called dma_alloc_coherent() for 4 pages on a platform device
with a 24-bit (or 32-bit) mask:

 - CONFIG_DEBUG_VM=y: without this patch both cases hit the same BUG,
   with zone index 0x3 (DMA) or 0x6 (DMA32). With it, neither does.

 - CONFIG_DEBUG_VM=n, 32-bit mask, 1.3 GB of inactive file cache in
   ZONE_DMA32: without this patch direct reclaim ran with
   reclaim_idx=0 and scanned no LRU pages. With it, reclaim_idx was 1
   and 82 pages were scanned.

The module set the flag directly instead of creating buffer_heads, and
comedi was not used.

Reported-by: syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2aaf04.730ae3bf.1c51ce.0029.GAE@google.com/
Fixes: cc715d99e529 ("mm: vmscan: forcibly scan highmem if there are too many buffer_heads pinning highmem")
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/vmscan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..9db6f2fb93fd 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -7112,10 +7112,14 @@ static void shrink_zones(struct zonelist *zonelist, struct scan_control *sc)
 	/*
 	 * If the number of buffer_heads in the machine exceeds the maximum
 	 * allowed level, force direct reclaim to scan the highmem zone as
-	 * highmem pages could be pinning lowmem pages storing buffer_heads
+	 * highmem pages could be pinning lowmem pages storing buffer_heads.
+	 * Leave requests for ZONE_DMA or ZONE_DMA32 alone: they cannot use
+	 * highmem, and __GFP_HIGHMEM combined with __GFP_DMA or __GFP_DMA32
+	 * is not a valid zone modifier combination for gfp_zone().
 	 */
 	orig_mask = sc->gfp_mask;
-	if (buffer_heads_over_limit) {
+	if (buffer_heads_over_limit &&
+	    !(sc->gfp_mask & (__GFP_DMA | __GFP_DMA32))) {
 		sc->gfp_mask |= __GFP_HIGHMEM;
 		sc->reclaim_idx = gfp_zone(sc->gfp_mask);
 	}
-- 
2.53.1-Meta


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681104;
	b=ataLrRWsq1Bu/t97PfFWF5ent5DNXhbWc6DXZnu9JLNfwZg0CVXbgAmeDDdX2iaBrVVe
	 l/5MfquF4WYlQqmlEWKdgOIEFJoY9CXe+z1FbiW24vzUSeffNkaq+8Yzg5+1QUxoShDEs
	 caPmmVdNqyR0T9xFP+huQpyDCJMirq/RRsFXBDdpYGN9yROBjkVXvxYkF0/KrgeaN72cN
	 Der/pnIh0RDb62HG9uDhDxHOaSkLorobinRO2ldH1KoC9l9x76cW/e4hFcCU8JOG9+vye
	 RxucGwCx6vUKMfuzv4IAn7D/6vcYeP7ZfFRBz8jOlzuSicHUct+3WfAFrg+Am4s6E0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681104;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:In-Reply-To:
	 References:Subject;
	bh=NnNa+22P6OOCqeoEoQmKjEQ82RjrRkGAViaTO2+c57Q=;
	b=AscKovgwrjNCuDQUyxd9r5Dij2P8viuPx0JIH2guC7JBUw4gbyNnDZZTDDHdXJZmNoOW
	 c6LAse8EScQafyevaQMj1wKNRWTgIkrF+xPZvKBybrHKPuA4Jt6LLeWQ7/eOjgVUUW4vK
	 lqQr0ASkHsxy7ikSgdxiZ4syy1q1vYngxrGwk8Tw60kFRvPYYY29s5es6Gk2P2SaGdebx
	 0skTDlD80L6qMviHMRwwN8drGRqcY2gxLxqAzQ1UuGKHQndgF8icKLnMAekMgpZSIjVtI
	 7b+0wIney69m8Wcr3h7k7pG6nHgr1EKCZLyWsb3YBz//S6zD1G/olAqN+SvH9zLfM1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RFrwlk80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AB2606A685;
	Thu, 31 Dec 2026 01:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RFrwlk80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0051F000DB;
	Thu, 31 Dec 2026 01:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681103;
	bh=NnNa+22P6OOCqeoEoQmKjEQ82RjrRkGAViaTO2+c57Q=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=RFrwlk80ChF9OvrlrTozcWugmRYHQiMbsInyxFQPmHsxOYY7oEF9e0vUKeuPfgGmR
	 z2YLM5/BfBlDploMC6NA/RKpsq+zhc9kd9tyg9bHipvg3ce//mXPrcxY2pPOkMdeqY
	 1Q7O1TxM2l24OmuViV32O7bzcAH62d6Vp2WTC5gI=
Date: Wed, 30 Dec 2026 17:38:23 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman@kernel.org>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 1/4] memcg: make the per-CPU charge stock page size aware
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

From: Michal Hocko <mhocko@suse.com>

Size the per-CPU charge stock at 256 KiB rather than 64 pages, as
proposed by Michal Hocko [1].  On 64K-page kernels, this reduces
the stock high watermark from four MiB to four pages.  Keep at
least two pages per slot so the low watermark cannot be zero.

Leave MEMCG_CHARGE_BATCH at 64 pages.  Reducing it globally caused a
busy memory.stat reader to flush statistics more frequently.  It also
reduced the amount of work done by one BPF proactive reclaim call.
The stock-only change preserves those other uses of
MEMCG_CHARGE_BATCH.  Measurements are below the cut.

Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org [1]
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman@kernel.org>
Cc: <stable@vger.kernel.org>
---
Testing on 72-CPU emulated arm64 with 64K pages:
In an earlier three-way test, an unpatched kernel and this stock-only
change had 113 reclaimed pages in the same focused BPF test, while
Michal's global batch change had 57.  A separate powerpc64 test
measured about 10 versus 160 statistics flushes per second with the
global change; stock-only retained about ten.  On the four-change
stack, 72 sparse page faults succeeded; peak memory.current fell
from 52,428,800 to 18,219,008 bytes compared with the unpatched
kernel.  Neither endpoint OOM-killed the workers, so avoidance of
Robert's production OOM was not established.

The tested source is identical after folding the two diffs.  The
effects of "memcg: make MEMCG_CHARGE_BATCH page size aware" and
"mm/memcontrol: limit page size scaling to the per-CPU charge stock"
were not separately isolated in the latest run.

 mm/memcontrol.c |   17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

--- a/mm/memcontrol.c~memcg-make-memcg_charge_batch-page-size-aware
+++ a/mm/memcontrol.c
@@ -2104,9 +2104,14 @@ void mem_cgroup_print_oom_group(struct m
  * Watermarks for a charge stock slot, in the spirit of pcp->high and
  * pcp->batch: MEMCG_STOCK_HIGH is the high watermark at which a slot is
  * trimmed, and it is trimmed down to MEMCG_STOCK_LOW rather than emptied.
+ *
+ * A slot's charge is in memory.current but is not in use, and every CPU can
+ * hold one for the same memcg. So size the slot in bytes: 256KB, which is
+ * MEMCG_CHARGE_BATCH pages when pages are 4K. MEMCG_STOCK_LOW must not be
+ * zero.
  */
-#define MEMCG_STOCK_LOW		(MEMCG_CHARGE_BATCH / 2)
-#define MEMCG_STOCK_HIGH	(MEMCG_CHARGE_BATCH)
+#define MEMCG_STOCK_HIGH	MAX(SZ_256K >> PAGE_SHIFT, 2U)
+#define MEMCG_STOCK_LOW		(MEMCG_STOCK_HIGH / 2)
 
 #define FLUSHING_CACHED_CHARGE	0
 struct memcg_stock_pcp {
@@ -2177,7 +2182,7 @@ static bool obj_stock_flush_required(str
  *
  * Consume the cached charge if enough nr_pages are present otherwise return
  * failure. Also return failure for charge request larger than
- * MEMCG_CHARGE_BATCH or if the local lock is already taken.
+ * MEMCG_STOCK_HIGH or if the local lock is already taken.
  *
  * returns true if successful, false otherwise.
  */
@@ -2188,7 +2193,7 @@ static bool consume_stock(struct mem_cgr
 	bool ret = false;
 	int i;
 
-	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
+	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
 		     !local_trylock(&memcg_stock.lock)))
 		return ret;
 
@@ -2304,7 +2309,7 @@ static void refill_stock(struct mem_cgro
 
 	VM_WARN_ON_ONCE(mem_cgroup_is_root(memcg));
 
-	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
+	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
 		     !local_trylock(&memcg_stock.lock))) {
 		/*
 		 * In case of larger than batch refill or unlikely failure to
@@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct me
 static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 			    unsigned int nr_pages)
 {
-	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
+	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
 	int nr_retries = MAX_RECLAIM_RETRIES;
 	struct mem_cgroup *mem_over_limit;
 	struct page_counter *counter;
_

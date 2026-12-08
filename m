Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725136;
	b=ZZNZgI0UY8/tQNkEdfTTAfqZ4f4BskG0B6bXB/w78ittZxrCAcZ8yYqsX1QfeDhBPmXx
	 2N2/kCkhx3AOKmOfIcWngFiuK3MSkoRmiP1cgAEDMm+gJJIOdZcNS13zJd6yz/Bv4INc8
	 T1UcyoTt9MogSyvHGFNh696k+esCJmSGGce2nurSHs6WGI2UaIrze5oBUNnW7v4LYKeOe
	 7hmXGGo4fu+1OERRhcjE0ujI6gpaD6Mk37FLGLisAWGv7JtRhdPvOPoKOOTEFfPyq+QMc
	 tYAhMf5Y0Qc+s3VQQfjQHwG80l1bOTk5Wp1At9uR+1HpRaOXNrftrCwZyhGyACFX/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725136;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aO6+zI/GCBwkWBC8dlbwCGxZQqZV4qwcKXC+Pf3Xgl4=;
	b=hBxePnwwvqpSzUoFVG86trQTfbi548JdJ+LP8dKV3Nar5xWD+QQUbbDJrPau9VRWAYwF
	 4zq0HKuOGrhbgnZNsnFNfnbm/edTPN9wGo58C/klp92Ogy7TC4jle1OXJGmbvxdhtNIeQ
	 TEstFLUoz+UOu1zWGCKd/P71h27PskNWHm/jNk8YxzOQKEaXZFSWYAgmHkS5qH7mM2hbS
	 hO6Z8Zg/MImbyWHOtRFgVmABZ04EWKn7hzT6efdkPvUjqktoMvgPoYn4y0sXyIqyKx4gQ
	 5fIKVIYxa5KIw9sxQekiZcSYsjLYKc7V1j+5qC+6YKPaKdOtT7rkhXDLi81avW4EO4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DM3Lt9ht;
	arc=none smtp.remote-ip=91.218.175.231
Received: from mta0.migadu.com (out-231.mta0.migadu.com [91.218.175.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7E5606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7E5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DM3Lt9ht
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wj1VX9lcqPi67h6BX3vjijZvghg3CMcacpKv7izxoCo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796725132; v=1; x=1797329932;
 b=DM3Lt9htvJ5zLhjnc+IIuqdPmYu20On8PMtyZevBZWsSy4N/QCVlBVKBFOANp4dOQgWeZmTm
 cOuDdsTUfOJTp1MdkjK2AxY5EdPb1tKHl9ia/8gClvGHGUhbKh2SKaLFnQrb/hXjwt+PXrbvT3e
 UKJ0M3ZDuFc0KlTPEEEnLl5Y=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 984542065ea15c2f;
	Tue, 08 Dec 2026 10:18:52 +0000
X-Mizu-Trace-ID: 984542065ea15c2f
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: stable@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Yu Zhao <yuzhao@google.com>,
	Kairui Song <kasong@tencent.com>
Subject: [PATCH 6.18.y] mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()
Date: Tue,  8 Dec 2026 18:18:53 +0800
Message-ID: <20261208101853.17381-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120745-travesty-captivate-73f9@gregkh>
References: <2026120745-travesty-captivate-73f9@gregkh>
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

From: Hui Zhu <zhuhui@kylinos.cn>

lru_lazyfree() calls lru_gen_clear_refs() after lruvec_del_folio(), but
lru_gen_del_folio() has already cleared LRU_GEN_MASK, so folio_lru_gen()
returns -1 and lru_gen_clear_refs() exits at its "gen < 0" check without
clearing the refs or PG_workingset.

A MADV_FREE folio therefore keeps the state it had before madvise(2),
even though madvise_free_pte_range() has already cleared the accessed and
dirty bits of its PTEs.  lru_gen_folio_seq() places it one generation
younger, and PG_workingset puts it in the last tier, so sort_folio()
promotes and protects it instead of evicting it and charges it to
lrugen->protected[], which read_ctrl_pos() uses to balance anon against
file reclaim.  __folio_inc_gen() clears the refs but not PG_workingset,
so this repeats every time the folio reaches the oldest generation.  If
the folio is redirtied first, ttu_anon_lazyfree_folio() keeps it and
lru_gen_eviction() packs the stale state into the shadow entry, so a
later refault is promoted to the youngest generation.

Call lru_gen_clear_refs() while the folio is still on the generation
list, as deactivate_file_folio() and folio_deactivate() already do.  Its
return value only says whether the folio is in the oldest generation,
which lru_lazyfree() does not need because it re-adds the folio below.
Keep folio_clear_referenced() unconditional: the classic LRU needs it,
and it also covers the folios that lru_gen_clear_refs() skips.

Link: https://patch.msgid.link/20261109021611.22247-1-hui.zhu@linux.dev
Fixes: cc8ec7be78ff ("mm/mglru: optimize deactivation")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Barry Song <baohua@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: <stable@vger.kernel.org>

 mm/swap.c  |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

(cherry picked from commit 448293c44d86abaff45d6f6919e6056ad97eaa31)
---
 mm/swap.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/swap.c b/mm/swap.c
index 20209e0efc2c..1a4ab2f9ebf2 100644
--- a/mm/swap.c
+++ b/mm/swap.c
@@ -642,12 +642,10 @@ static void lru_lazyfree(struct lruvec *lruvec, struct folio *folio)
 	    folio_test_swapcache(folio) || folio_test_unevictable(folio))
 		return;
 
+	lru_gen_clear_refs(folio);
 	lruvec_del_folio(lruvec, folio);
 	folio_clear_active(folio);
-	if (lru_gen_enabled())
-		lru_gen_clear_refs(folio);
-	else
-		folio_clear_referenced(folio);
+	folio_clear_referenced(folio);
 	/*
 	 * Lazyfree folios are clean anonymous folios.  They have
 	 * the swapbacked flag cleared, to distinguish them from normal
-- 
2.53.0


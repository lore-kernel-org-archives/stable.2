Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067180;
	b=vPtakFjzPGOkNEFwIMbXn5JJRL0zkEV6kDKGk4YC0xks4Ggzt+vwblL2zmlo5L5tK05I
	 ZwUkDuW/mkB2YfPLzDk/eHblxCU85UC+veD5zTzSR/0Vr/9cjL/MtiECJjRhUScsT+6A2
	 IG5Z/a7D7VI8TYIWTWJ1QaoyvrBFDw55g5wb2kWzMvGeEq7rjcT/JdpRrMGSobQ/wKhVM
	 vm7Fgd4MTJ8kCeTMwuY5CM6Il9JhiQ4fNpJpaG4sfPLcmk3tsiLPe+xa7LN549VIr71eD
	 tpmtt4ebzCXuHjb5Bx/ZhvNFYAwJemrJP2wce8RsCPRhaTcllLWX67NNSOnO9+QgqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lX5kBasp274FCmf/+t55YPWrDHP7/lr/GQW118sa+SY=;
	b=3xU0sFoD8NmEyVSVP3TDZxoTOklI6HgTNQtAZV4PkBQhHoC8Yi37mQyXTq/8302eGl0K
	 o+LvFOVS2Ivir8ka9gXNE77Vf0tzi7x9bOQrxpBhOHSgRYeaBBqGo+ls7cIas+4+2eUOi
	 U+EeOysObdHNn69G4u6EFBSb5pVMwpk0dFlAf7Yg8uspoVd/WVACEcg7aB+OVuKWwhb5t
	 RG++Ylv7/ElPBMLTMUK6QDHvE9mDwMdUJCn865giXHJobH1Y3Yy7W7w/DePgnBrcLJYv1
	 hbeX06bCgh9AKHWi7A42tkewSSFIFjOFKx8E1jRswISM9PsvIkFMkMN9pfgFuZixHCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePX65mc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95007606A31A;
	Sat, 12 Dec 2026 09:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePX65mc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8A11F00936;
	Sat, 12 Dec 2026 09:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067180;
	bh=lX5kBasp274FCmf/+t55YPWrDHP7/lr/GQW118sa+SY=;
	h=From:To:Cc:Subject:Date;
	b=ePX65mc8AQyrkEI14RPE6QUz00ikw6IjiB5OMFH5Bh6vAPVNaiLGF7vTfFynTUXTO
	 Sg2kA819z9CsulVYTXEZtH/p2GlXR68dBSLYvsP8al97QRSLlHnFHnynO5JBvWYr8L
	 zBxaqkdJNA7BsytdEX82wiUMGWCeWNOhyXG+jJNmNRbbiUq2PFEYd3UD5f8uwheXXk
	 3+M6YtCV6OZaJjLHZAwvS8tajLZSRnLhsbTO2uEk0ExJYQTHoax1GuKUEDrsaMq+qS
	 sgl27dM3xzDErB/QUDW2KTbhAe4PbDLFPEzd42N3+mdTinuk2A+OEl9BL1Of5CLPWn
	 a70Chr/FqKKFg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	kasong@tencent.com,
	david@kernel.org
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	yuzhao@google.com,
	kaleshsingh@google.com,
	mason@kernel.org,
	stable@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Barry Song <baohua@kernel.org>
Subject: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory leak
Date: Sat, 12 Dec 2026 17:19:33 +0800
Message-Id: <20261212091933.58467-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Chris Mason <mason@kernel.org>

reset_bloom_filter() leaks a Bloom filter if two page table walkers race
to allocate it for the same lruvec.

iterate_mm_list() picks the first walker of an iteration under
mm_list->lock, but that walker calls reset_bloom_filter() after dropping
the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
in between, which makes the next walker the first one too:

    walker 1                          walker 2
    ========                          ========
    iterate_mm_list()
      spin_lock(&mm_list->lock)
      first = true
      spin_unlock(&mm_list->lock)
      reset_bloom_filter()
        filters[gen] == NULL
                                      iterate_mm_list()
                                        first = true
                                        reset_bloom_filter()
                                          filters[gen] == NULL
                                          filters[gen] = bitmap_zalloc()
        filters[gen] = bitmap_zalloc()

Nothing points to walker 2's filter after that, so it is never freed.

The fix used here is to call reset_bloom_filter() before dropping
mm_list->lock.

Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[Barry: Clarify the patch title to highlight the memory leak]
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 The patch was originally proposed by Chris and passed on to
 Kairui and Barry by David.

 mm/vmscan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..73ec56bdc4eb 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3428,11 +3428,11 @@ static bool iterate_mm_list(struct lru_gen_mm_walk *walk, struct mm_struct **ite
 	if (*iter || last)
 		reset_mm_stats(walk, last);
 
-	spin_unlock(&mm_list->lock);
-
 	if (mm && first)
 		reset_bloom_filter(mm_state, walk->seq + 1);
 
+	spin_unlock(&mm_list->lock);
+
 	if (*iter)
 		mmdrop(*iter);
 
-- 
2.39.3 (Apple Git-146)


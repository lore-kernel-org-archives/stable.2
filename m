Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278931;
	b=DhWd6EXV9qnarl6Ew064fBOZidB6Up276o2WLLeVYRoSXg9Fws4dUwPkUYkOV6QW7Hm/
	 A3S9Zll5O7Sk47qU4bNkCnW0oktOudHzRnFGBFYDeUfRvqwQ3mapab+tZxI9qeOuNojeP
	 33R7SaR0QAxn6eqol6lK1YzE/wzOg8t4iqazZnod82WdUD9cIHe4G4FJcmZ0oqdwBBPGg
	 zH6flWGbBnKlsWxKdOl6tNYU3QQvddxCeIks70oIsVxeBVjZvkCQkxoJxEbjbjPJRWOTV
	 t8FVkxBilLU9BtH16oFnuQXqPKg22oucxtm7skGWRn7bcYTjpFTlRlYhYKFL9HrpB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=euTUGYMCjb135h4utXpo8HfjpvQVaCIqYp/+RHoCFf8=;
	b=cRPYijTcM47+jighNk6Oh3M9LIjjvE5nVSW8qs6LA5iQvtbHQRragpcJaST2BNm4wH38
	 uleYSPgHlJvVt7C8mXYgVWl9SI+/NnkQkIFYHfELj54AB1j4vaxhyuFVKEqrRy5TUGbBX
	 qQ2BvQ4pqU2N8PLfx10WOgWHLBgfSuvrbUoLLWLozvXhcqQwEuM8U8o0vAd2n8VF5zzr3
	 aN1Qk0ZJ+hb6VGwl0gHet044F9iqy42cluAakegTvuuNZ9bsF9KlRfCgrByLshdz5yU5B
	 fwEDZm/afyYBoCA6+NEzdxCGDw1ES0qFBZan2bmIoGQbotszMcfiBYN/oX7zly7mY/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lx0zrbHu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A524B606A687;
	Mon, 14 Dec 2026 20:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lx0zrbHu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBCB1F00936;
	Mon, 14 Dec 2026 20:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278931;
	bh=euTUGYMCjb135h4utXpo8HfjpvQVaCIqYp/+RHoCFf8=;
	h=From:To:Cc:Subject:Date;
	b=lx0zrbHuMvnmupi6OUw4KJUkW31+j2V3Otw3Bs2dvIVlb06Yi91y2ewiUwMv1TVMh
	 hGeYIbccnc0aYVzdEl8E21r3mz7DIfxmBZ4dVQOCscfCEInbzq1L9Arpm5bKLVh87A
	 GgY0lyStciSeUo91K1IvBn8QwcZ6ICoAtpXu8BM8dH9auKLZYhKRwSnTBSXzYYom1B
	 cgPn2VLwePxGQDSJjXO/SEHnJpiGL1QuQLy3b6G2BNz33WTglBbmQTUoSLOJJ7+Mys
	 Cy0YThj1eVIv9P1GeQBgjvb12JDhWy7Svi189TwEuWRpXXVFzDWuOlbeAyXfyKkeL2
	 YffxyLR69T+Hg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	david@kernel.org,
	kasong@tencent.com
Cc: baohua@kernel.org,
	axelrasmussen@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	hannes@cmpxchg.org,
	kaleshsingh@google.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mason@kernel.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	stable@vger.kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	yuzhao@google.com,
	Kairui Song <ryncsn@gmail.com>
Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in reset_bloom_filter()
Date: Tue, 15 Dec 2026 04:08:39 +0800
Message-Id: <20261214200839.47372-1-baohua@kernel.org>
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

Fix the race by using cmpxchg() to install the newly allocated Bloom
filter and bitmap_free() to free it if another walker has already
installed one.

Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Suggested-by: Kairui Song <ryncsn@gmail.com>
[baohua@kernel.org: Changed the title and implemented Kairui's suggested
 fix using cmpxchg() and bitmap_free()]
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 The patch was originally proposed by Chris and passed on to
 Kairui and Barry by David.

 v1 -> v2:
 - Use cmpxchg() and bitmap_free() instead of moving
   reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
   This avoids a potential lock ordering inversion on PREEMPT_RT.
 v1 link:
 https://lore.kernel.org/all/20261212091933.58467-1-baohua@kernel.org/ 

 mm/vmscan.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..e4847142b566 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
 	unsigned long *filter;
 	int gen = filter_gen_from_seq(seq);
 
-	filter = mm_state->filters[gen];
+	filter = READ_ONCE(mm_state->filters[gen]);
 	if (filter) {
 		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
 		return;
@@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
 
 	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
 			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
-	WRITE_ONCE(mm_state->filters[gen], filter);
+	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
+		bitmap_free(filter);
 }
 
 /******************************************************************************
-- 
2.39.3 (Apple Git-146)


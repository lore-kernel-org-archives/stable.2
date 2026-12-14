Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242406;
	b=IWcc+m54qWKFye0odni0gxhROg5CwD11pvxceiKVN6KjXKEX5HIV/hAkQwlbNLkgU5XA
	 QLjhnJt+QKO58RfvY1qCoBGEuNS2JeRj0xfIAOU9GOuJedHJ387Y6XRs2cHNDaU6g1F7T
	 Nn5lS79Ow6KZdHFTOinqiS8+ObiNDtnD+BqluaZhzePlKcKqT0OXqoZGmoojvE02EiCrP
	 zEMp3nV+fk42hDTtFQ5wwOTIgnS3/Uy3IFNum1rII2HI1hcefDhu769PT2UQ8ivmfyLyu
	 Xv41OjsFwcO8f4OKz6FSSu7jUyKUOauJUIYHCuYJfWVxqSl0HjpTQ4waJyqtz78MYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NQSFsaAEV74eG8Ftm5398ehdinQYr2s5DQqANvWUDC0=;
	b=oqjgN9YvjwTkVRxkAdH7CMkPPqS2uihRJGDI4w4hr1UwtuoRGX7pjwo0tUzF/+JknFtG
	 LIgRjpxQ8jT1jO0XplrdK7U97dNaK1uxm5LZjKdUnVFIb+6VQ7n736Ub2iu99Oz/ARZOH
	 GDmYPb0OpPABcIQbONvInyV84236qiUJeC4vBlF37h3Sm8L4BHGceD/QLy5abVAUAL5Ml
	 +eFILwBleNhOTXrSCTOdmQ7muZuK7OgnV/pXl1/HxjQW9ywOEmcxJghJSoT8opX1Ggu/F
	 pkfk1YBE2hTc0hHjF4JAcaIYVKSM0xwklpOGGuV1L60EP6TKYt8ywBO+aI7sSsJJI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg83ZlEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169E3606A329;
	Mon, 14 Dec 2026 10:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg83ZlEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3FDA1F00936;
	Mon, 14 Dec 2026 10:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242405;
	bh=NQSFsaAEV74eG8Ftm5398ehdinQYr2s5DQqANvWUDC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tg83ZlEKkN+gnkW4nFV0y4olLkRhkAKY4LazgC94pzEadXSn3Jq199xIUiVxnTmli
	 xvwX03zobn+gSa1Pm5sAGhxzrF4NJFRkc3d/dI9hIhRUi+9o1z/R9DQu/GcjqyC9F+
	 dETv3KaTfcn8dhjbXWFek1orQAFSYuF++z4unWfpMsle87iMX88vsOmMzuNs2F5I5z
	 YIuLtF6HEOAhH6Bfn+G5yuVVSHc74kXFpYqvRZEqYCz9O4JL1ZyB2uCb67TeV97iFT
	 gA+jizQOo2AiV/wxa8UKGrK2r4LM5vM6L3JvXWAL213YH167VwZqdSiuN7CPiQJ3nW
	 corZKBrANKgUA==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: ryncsn@gmail.com
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	david@kernel.org,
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
	yuzhao@google.com
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory leak
Date: Mon, 14 Dec 2026 17:59:56 +0800
Message-Id: <20261214095956.75498-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 4:34 PM Kairui Song <ryncsn@gmail.com> wrote:
>
[...]
> Hmm, the problem is, we will be allocating under mm_list->lock.
>
> We will have:
> mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
> __alloc_pages_slowpath() -> read_mems_allowed_begin() ->
> __read_seqcount_begin() -> seqprop_sequence()
>
> Here mems_allowed_seq is inited as:
> seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)
>
> And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT, spin).
>
> So it may grab alloc_lock, on RT I think.
>
> However, we have alloc_lock -> mm_list->lock in:
> mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
> -> lru_gen_del_mm() -> spin_lock(&mm_list->lock)
>
> Or in kernel_clone().
>
> So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
> use cmpxchg() + bitmap_free() for the race instead?

I actually went back and forth for a while before sending the patch,
wondering whether to stick with the original code (allocation under
the lock) or use cmpxchg(). I eventually concluded that `mm && first`
is rarely true, so the additional spinlock contention should be
negligible in practice.

However, the PREEMPT_RT case does seem to be a valid concern.

So this?

From 8a03c2d733abc95a8e9dec2f89506c31b9c260af Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 12:35:13 +0100
Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()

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

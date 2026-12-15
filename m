Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371286;
	b=SRNm8M//PWXYGXw9FrNKRa4y+5SDdEY3Hp8wv9kwdFSlu09YUoY4ZrmqnMAUezo0+JkX
	 Ho44lLVklLXBG7vwsFUPHJLIeJ16mqrC6IkrK779ShNqXzxD5507WX04ksHxo/cJYXAgH
	 PlzLXaAL6mpZsSaKKK2cie7CiZsuK5mXtNv2socl+RXdjreLCZ5pG3ab/TaO8o5kQuOxc
	 3JbDZJeKqhdXwXJXK2L3Rd60sQk2mf0E/a5lMiMKahuTJpIzs7D1dECk37wGm1BaAAkWh
	 UB83ojowGn/3k8LSIuWqo2c+1lgwCjoaBYbJpZTM06Ur1CdFU6awO5YsidMwxaCI96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IvI//1u8IBCjTZ9NsnNgNQ5dwkWoa282i7cA1y2mLlg=;
	b=k8Fksl9PZFa6XJR1FZP7OjaSNSnxbWa6WPySyvJTFqiBPlR0TZrbKBJeVBZnsfD0QzIO
	 21rPXiavRjnEn4anlRqizaz7zuJ0fGOhHHAGRzslLjxulDkD6WG12Oai8lP+ZmOkOJ/9i
	 6PWPBF/xCtvaXFA9bLrvez+X9sun3rb/7e8IbyVfSlVj90AFEh2g37KliptFYeXsXB4zT
	 qyZstlvs5HAGTM/6gfKwu1gPCqS1n13SCBzgtBq8xaTxW0CgPyygcL2aYKCVzPMJ3OeIW
	 +OBjSfAv1Yc4JW9uxWsbmqNZiMx7qVi3Jn9H1Sp4a0QZ7uyIm1NPmIN2q8tUV8R0n9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOYnZH9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3FC60A2601
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOYnZH9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52DD1F00936;
	Tue, 15 Dec 2026 21:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797371286;
	bh=IvI//1u8IBCjTZ9NsnNgNQ5dwkWoa282i7cA1y2mLlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LOYnZH9Y3r+9yXosfS926+xTWoJk57fr48CmMcXp5O2wxpP5c4PGGZywYQvDK0chi
	 8sfaZT0B7ZSLchlmEE+Tj8nPLudYwqge1hSVSMcA7qRnLT9v7nQQ6CCbc/eFiC8dR9
	 3rjuWickYCiAqG6PwTvtNKZ9a9zMmfT6ushjElFnvJtvZy4iU47+jRQ3A/QgkDo60Y
	 HeBlSlnpwPRiS60dZBHfS3TDfjbILnnBDuX0C4K1AJcGbbUgYj+q5TLSCEM1EuBjM+
	 ELGbFJoT29X+EX9Bj6Kg9pSuDZRrVuYr5Brj8OZLCvxhLUHcIuWKSe3EKAdF4QNlJF
	 zvdt4fBFno+Hg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Philipp Stanner <phasta@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] dma-buf/dma-fence: Prevent misordering for error checks
Date: Tue, 15 Dec 2026 16:48:04 -0500
Message-ID: <20261215214731.2862361-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121539-coveted-tabby-43ed@gregkh>
References: <2026121539-coveted-tabby-43ed@gregkh>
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

From: Philipp Stanner <phasta@kernel.org>

[ Upstream commit 878c885830ef004a32e8974c4d1ae14e2ea30c5a ]

Many users of dma_fence do things like:

// Thread A
dma_fence_set_error(f, -EINVAL);
dma_fence_signal(f); // <- test_and_set_bit() orders against the above.

// Thread B
if (dma_fence_is_signaled(f)) // <- Does test_bit(), no ordering.
	pr_info("err: %i\n", f->error); // <- Can be loaded first.

There is no memory ordering between reading of the signaled-bit and
reading of the error code. This can result in outdated, wrong error
codes being evaluated by the user. That's a significant bug when we
consider that fences' purpose is to propagate the state of jobs running
on hardware.

dma_fence_get_status() does take the fence lock, presumably to ensure
ordering, but it is broken, too, because the read misordering can simply
happen within the critical section.

It's not entirely clear since when this bug exists, but at least since
dma_fence_get_status() was added, which is why its birth commit is
marked as the Fixes commit here.

Ensure ordering for everyone evaluating the error code centrally by
using test_bit_acquire() in dma_fence_test_signaled_flag().

Cc: stable@vger.kernel.org
Fixes: d6c99f4bf093 ("dma-fence: Wrap querying the fence->status")
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261120111615.2940647-2-phasta@kernel.org
[ sashal: Updated eight direct test_bit() calls because dma_fence_test_signaled_flag() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma-buf/dma-fence.c | 12 ++++++------
 include/linux/dma-fence.h   |  8 ++++++--
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/dma-buf/dma-fence.c b/drivers/dma-buf/dma-fence.c
index 14426a93b29a0..a50e3df04887e 100644
--- a/drivers/dma-buf/dma-fence.c
+++ b/drivers/dma-buf/dma-fence.c
@@ -545,7 +545,7 @@ void dma_fence_release(struct kref *kref)
 	trace_dma_fence_destroy(fence);
 
 	if (WARN(!list_empty(&fence->cb_list) &&
-		 !test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags),
+		 !test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags),
 		 "Fence %s:%s:%llx:%llx released with pending signals!\n",
 		 fence->ops->get_driver_name(fence),
 		 fence->ops->get_timeline_name(fence),
@@ -594,7 +594,7 @@ static bool __dma_fence_enable_signaling(struct dma_fence *fence)
 	was_set = test_and_set_bit(DMA_FENCE_FLAG_ENABLE_SIGNAL_BIT,
 				   &fence->flags);
 
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return false;
 
 	if (!was_set && fence->ops->enable_signaling) {
@@ -658,7 +658,7 @@ int dma_fence_add_callback(struct dma_fence *fence, struct dma_fence_cb *cb,
 	if (WARN_ON(!fence || !func))
 		return -EINVAL;
 
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
 		INIT_LIST_HEAD(&cb->node);
 		return -ENOENT;
 	}
@@ -775,7 +775,7 @@ dma_fence_default_wait(struct dma_fence *fence, bool intr, signed long timeout)
 
 	spin_lock_irqsave(fence->lock, flags);
 
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		goto out;
 
 	if (intr && signal_pending(current)) {
@@ -792,7 +792,7 @@ dma_fence_default_wait(struct dma_fence *fence, bool intr, signed long timeout)
 	cb.task = current;
 	list_add(&cb.base.node, &fence->cb_list);
 
-	while (!test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags) && ret > 0) {
+	while (!test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags) && ret > 0) {
 		if (intr)
 			__set_current_state(TASK_INTERRUPTIBLE);
 		else
@@ -824,7 +824,7 @@ dma_fence_test_signaled_any(struct dma_fence **fences, uint32_t count,
 
 	for (i = 0; i < count; ++i) {
 		struct dma_fence *fence = fences[i];
-		if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
+		if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
 			if (idx)
 				*idx = i;
 			return true;
diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
index 40f2c2e0c7168..54bf2ac5c79f6 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -47,6 +47,10 @@ struct dma_fence_cb;
  * atomic ops (bit_*), so taking the spinlock will not be needed most
  * of the time.
  *
+ * Testing DMA_FENCE_FLAG_SIGNALED_BIT with test_bit_acquire() pairs with
+ * test_and_set_bit() in dma_fence_signal_timestamp_locked() so readers
+ * see stores made before signaling, including the write to @error.
+ *
  * DMA_FENCE_FLAG_SIGNALED_BIT - fence is already signaled
  * DMA_FENCE_FLAG_TIMESTAMP_BIT - timestamp recorded for fence signaling
  * DMA_FENCE_FLAG_ENABLE_SIGNAL_BIT - enable_signaling might have been called
@@ -419,7 +423,7 @@ void dma_fence_enable_sw_signaling(struct dma_fence *fence);
 static inline bool
 dma_fence_is_signaled_locked(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {
@@ -449,7 +453,7 @@ dma_fence_is_signaled_locked(struct dma_fence *fence)
 static inline bool
 dma_fence_is_signaled(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {
-- 
2.53.0


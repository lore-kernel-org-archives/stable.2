Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371633;
	b=3Gek8Y8qjo5xdJv+viTEafyfGi4wTRuGI8uQ55GHG586b41kuxsb+1nOBrkIPJFLs8ze
	 PmHIDOI4OyGAd9f5ZLZlLpQr1Wwst+Yq0TAMxEhdz5PnhKAD49sJvJRPJp8kpyaPp3wDH
	 baDLXdiJ76OG8zVhdmuAbGGjOTetGxVK41ZjGCNfLqoZged6uw4SkY4uX/rg3Fm5LsAox
	 sQRihDjbnxEDFQCEr6uv0fSCDZYdhtAnNQBbpDoyaTLmt8IkUGxSbVEo3V8N0rk1vJ9DI
	 L1LUpvTNBxj3Ov5FHPAXDs75lGtw54ADMJbca84UBZ3BD+uQvoDV6zbSr+dWJ0XDhNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pCR12boHtQnsZGPkgs45SNYe9BUfn0CdAdZ4VZ4eUT8=;
	b=FOo2ZLL/Vb4/l8+OLvnGrB1plKVgHorX7AnZbUgu9kIJNKXquNnkFiQmbtGULENPS88z
	 LzViTHtOFcCut6UnavfIH1mADluPu3ZpZJIaiAS5tJCkh1eRq5Y9kOkihBf9lBJ73exlF
	 e2l5/wzywtC+p91xauRquE90rVcbRSLxM5xvhvyOdijlAwjpPrlYcxtFVOVXHcQVY9fic
	 UNnr6o9Q5we2fvyxf6jwtXwCY7y2KJ/T/Zn5YvTXKqYqWuv2j5GSs2EKZOjbXJueD48Br
	 oBWhgGnQgYTfWFophHacezxBB3GaXXWLLfm/5CVp2KCxXTnI+u40gntgZMwX/PmJueA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrVanlPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD030606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrVanlPT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD11D1F01565;
	Tue, 15 Dec 2026 21:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797371633;
	bh=pCR12boHtQnsZGPkgs45SNYe9BUfn0CdAdZ4VZ4eUT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BrVanlPTVZC3+UqSw9xQNQJGYo9zL+gUNweUAzQzWDcNEGZpjq4aP0pgohvNcuGeD
	 /g9w8yXk8Pz2fbd26T132cjsD1NxkPOSVgdWi109wVPUEDt8ceuof6yDy0qhajD3xt
	 0iCU1XifS1YuAzm06spO38BKBDE+Nio7yMfURREomzmmfI7gOdwujI3zdS1LgJumOL
	 +Jg7BpJHD+bRu99QRDoD3obcKNjR2fb6Ks6RZry8VJjpKNxlBUwaRt3KfWtTYuwfrd
	 J6YKyduVfCaD+uYSbDGUmmIcKIuJ6Y1jSUUpSuaWn0KEOAmTETadyFcvVhqfLUE7nj
	 AG63eVyD/DfjA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Philipp Stanner <phasta@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] dma-buf/dma-fence: Prevent misordering for error checks
Date: Tue, 15 Dec 2026 16:53:51 -0500
Message-ID: <20261215215320.2978918-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121540-refusal-unsubtly-def5@gregkh>
References: <2026121540-refusal-unsubtly-def5@gregkh>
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
[ sashal: Used test_bit_acquire() directly at each call site because dma_fence_test_signaled_flag() is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma-buf/dma-fence.c | 12 ++++++------
 include/linux/dma-fence.h   |  8 ++++++--
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/dma-buf/dma-fence.c b/drivers/dma-buf/dma-fence.c
index 30ede384c7a5c..fb4d7b2974b4b 100644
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
index 0e84cd00d6ea5..3e6716f323588 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -46,6 +46,10 @@ struct dma_fence_cb;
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
@@ -418,7 +422,7 @@ void dma_fence_enable_sw_signaling(struct dma_fence *fence);
 static inline bool
 dma_fence_is_signaled_locked(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {
@@ -448,7 +452,7 @@ dma_fence_is_signaled_locked(struct dma_fence *fence)
 static inline bool
 dma_fence_is_signaled(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {
-- 
2.53.0


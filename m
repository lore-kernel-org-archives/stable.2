Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372067;
	b=0XV3s7f8J10Hic4PXwCYWce3Ae1EsKHjktinVeC3uIfPWHmUft/wcmiq8O2quO6XpSqE
	 Aal1oACJ6vJx/HAVJXcHSBOGovL7omLPHKUjqm6R5Nx4Q/WXvHDnMz7SZbVxY3b+gSkVK
	 kR7fWNo1uGciZQoS8yiCdcloGJrMzvcwYmcsWNw1TlD0EbZwroMRXSDJzoqtJc2D/PKyr
	 InSy7AVZZk+gYHhUtXDEJasxsFIuFhOeyLSdbnunhJwUoXq1eTXDKAlaflLVpPH4A+8Km
	 tT7QqOte/VSHxI2KBHwb//JR0Ob3ckktrrMJslJiYzED1GynPi59JAn5+KsrFuYgnxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p/NMeq9zTONSRlyyvFxZdPYA46SOIHsDZO/QaKzYsJc=;
	b=zUBGqN4IvKgsKzVO68pM9sBARqM+KHOC9LbgBPkyaQRbZUIFZzo2IojvqBrZ4EGlyfVc
	 qjc407HDqmr9i+iTXFb1AlA8+1EXEC71wCRdCvxyIQdSbjJcLQ5BEsVu+6/DdIvxd9k/a
	 fFmdAlnzAstSR1fVefqKIwBmSlWJVImkbUAO9Cvm/plJZIP9d/ZspdjupyBaWCbDuPj1T
	 XR98f/bxP8IW2yPGO3MXbb3khWg48uHv65EBEUain+OswHS4CuuMFvuSXYd7bVybs/DTN
	 fG7dNyI+/H2tKUabQasK0/4lLAg9PH9IMt3ADHw4Qpw+ydyNcQ3nFUiWD0Q4v6ESXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcHExy2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D26606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcHExy2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D8E1F00936;
	Tue, 15 Dec 2026 22:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372067;
	bh=p/NMeq9zTONSRlyyvFxZdPYA46SOIHsDZO/QaKzYsJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UcHExy2dGLtEFaDla6hp5BYRdWwWo2IWXNIq9haxTgm1vj9vnDdNVRTjwzpVWAdye
	 h5KB5prac926iu4WuEcgUFNJFzZw+2rOXWnlPZ4dkxR8jSCXEBZfaIz5pvJxxUFOBX
	 2AEqpdmLVyoIS/YgCc0647ICVVzNqh7v6GXb+JrQBmzGhZifmjYbTibfxNj29KUlQW
	 bmy5+YPMrTInZPAG3Gthm1y1ndVOAQa9+kBMAwzZcPLDLcCKRjJ18DoWz3r5h+JqpS
	 00IigYMioXADV5TM9c+S2qrt8AXnTgjfP2/XMSnkfJ6txEEcf269h6feTbsi4SVY1d
	 TNj/9Iu3/6IVA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Philipp Stanner <phasta@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] dma-buf/dma-fence: Prevent misordering for error checks
Date: Tue, 15 Dec 2026 17:01:05 -0500
Message-ID: <20261215220027.3040507-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121540-handwrite-briskly-1220@gregkh>
References: <2026121540-handwrite-briskly-1220@gregkh>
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
index 041a4e8b01c96..922377f245fc5 100644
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
index e5cee16b93872..15388a0b1e023 100644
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
@@ -398,7 +402,7 @@ void dma_fence_enable_sw_signaling(struct dma_fence *fence);
 static inline bool
 dma_fence_is_signaled_locked(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {
@@ -428,7 +432,7 @@ dma_fence_is_signaled_locked(struct dma_fence *fence)
 static inline bool
 dma_fence_is_signaled(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342253;
	b=BDSb9MODFNSAzcRcTKFfLEgQV5MMIDglU2tq7FRGA4dgcKQBoCuXzTvsK1f9icJjAsGx
	 61RZWCr8Dqer/A1JBISbycl02gkVTuC/aA1x51kHNVCviCvygvpJzUndUIuX5ppeDwT7C
	 UOgfdaqIKpG9V0LKGyTAIA0avluQVFIozQ8jo5NEi8cJqmrZSbncUUQuidsreVEcKvAhM
	 9KlKVYS9uQdUcSOuvo3f3s1sbtGgR9UUquk+BIn0Yp+kztqo06zKeQptkJmrbDcDpfCtC
	 rUaW1ZxERE1horMW87oPcw9sf6mlwaA3GydO2AE2AVFFUEzpe3Q4TM6EMBhKtGKXkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342253;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=viMcNJgDj76ouJwiDicS9Y9c7xY3cJKJB9imdYPLZJU=;
	b=5CYj0FlgZUpVVyc12d7hoUrQ1QBGlm0fs5uhLq5DSwBSP74k+WfY02ZV8Z22O16JDuo4
	 +HgWKhUAmzgP6dBBNKvLhvftgJsg1gouhLr9k48px6FKza/+XbCvTQakwVArGFow38CoX
	 Y6YIRaogMKdP0etNBnXHWBJZKqRyTc7ihLdcjJfm9ons/AMZ+Bpz+l0FWKf+z2IuI6xXX
	 9FFKJG5FwsJiq0WLMHx267jIFjXjBDS3pAaMBPLwnM5vNk9UOi8Csh1c2tHwR5foYuYEk
	 RWZoXyBLLXMlphMAJI6pVCqz1g37OgPtsB+nUMd3Hk3xSqr96E6mQ4EUCKw1zXG754g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AlfNBCsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F58606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AlfNBCsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D141F00936;
	Tue, 15 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342253;
	bh=viMcNJgDj76ouJwiDicS9Y9c7xY3cJKJB9imdYPLZJU=;
	h=Subject:To:Cc:From:Date;
	b=AlfNBCsdNqHcgM/999V7HpBaB7ELC0hFzoiNs+NDNA5zEL7/oAKViWjdTwH3BQPn8
	 /0SFMjhzV1an9Uxva/tB0d0ZdwluerJfu0bxIg8b2vn7LDIQ7cDVO+3RKdhrRDHBoA
	 zJCswvbVbTBdgz3z+oHEOd/J6rH/kHcSn31ar3To=
Subject: FAILED: patch "[PATCH] dma-buf/dma-fence: Prevent misordering for error checks" failed to apply to 6.18-stable tree
To: phasta@kernel.org,christian.koenig@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:39:39 +0100
Message-ID: <2026121539-humpback-dried-0373@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 878c885830ef004a32e8974c4d1ae14e2ea30c5a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121539-humpback-dried-0373@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 878c885830ef004a32e8974c4d1ae14e2ea30c5a Mon Sep 17 00:00:00 2001
From: Philipp Stanner <phasta@kernel.org>
Date: Fri, 20 Nov 2026 12:16:16 +0100
Subject: [PATCH] dma-buf/dma-fence: Prevent misordering for error checks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
index dd07d128adc3..64330bf52561 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -487,16 +487,23 @@ const char __rcu *dma_fence_timeline_name(struct dma_fence *fence);
  * with the fence in any way. The user must, therefore, ensure through other
  * means that fences get signaled eventually.
  *
- * This function uses test_bit(), which is thread-safe. Naturally, this function
- * should be used opportunistically; a fence could get signaled at any moment
- * after the check is done.
+ * Naturally, this function should be used opportunistically; a fence could get
+ * signaled at any moment after the check is done.
+ *
+ * This function provides acquire ordering. This means that all stores
+ * preceding the signaling of a fence are visible in correct order to users of
+ * this function.
  *
  * Return: true if signaled, false otherwise.
  */
 static inline bool
 dma_fence_test_signaled_flag(struct dma_fence *fence)
 {
-	return test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags);
+	/*
+	 * The release counterpart is the test_and_set_bit() in
+	 * dma_fence_signal_timestamp_locked().
+	 */
+	return test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags);
 }
 
 /**


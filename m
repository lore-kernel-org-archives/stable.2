Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342257;
	b=iBkhU87oFZ/qn396Q/kd574yc/mWKgVsZUnyJxXdUadH0sG2XT2mF52D5yLkuFu/fnSs
	 1M9cyaoXdSlZWYrFkM78S9NG+Q+Zv9ANC51S/O/Qe3ise0mABrxqn71a/dEIWZyRoTaWK
	 EkWEKXjRHeIR8JWJ1x6Uh1NfCPfNLWVVpGQjCWqRZZQ/oe4R/VUxd51jB/D4uCSwiIb7p
	 0H3Q9MrVlG1Q9QNg1jkMrMZI2b6MJaLxA3dxcAZrisvQe64NuXwUR2pddQEkcVJqizoLV
	 OZfnrfuHp0EtXA/ZN+VM1yAj46v5oWe/fTQ7JgwEqYT0VKI2akfXYP1w5bagbsgmKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342257;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p2TS+kZI42S0AvaOsYniOb6t/idjm1L9ZjprfZRfN+k=;
	b=JZr3fWxoN+Apiu5i5poz7EGgStouTc/77Ia4zsVkBWftjviyuRTNUSJo1erriDBmHxYu
	 vz/N97p7EFGXibVNPm5Tpc03IKjuFG13rzckmbNMKOpLBUq7ehaf/ZguET5+iZLGG3cy2
	 DvTdjblGvQswjf4f0k1iHC8Cbt82ksuYzm30jvUTsS4LoEH9U4OwDozoMR4sy6Vje1T2q
	 yhzEVy68gT6rIoQgywI+YG4+4YdCn9dgpKgnj5oIIaODSxbswQNPWJyt20cOiY/TW2vOU
	 3APhqMMOxaQ2u8JrVAHpJa06MF0iBY4MlXJUzZUyVo9khTSxmgIRNrMLNu2AnHfTIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zsVRqbVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C25606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zsVRqbVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9F771F00936;
	Tue, 15 Dec 2026 13:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342256;
	bh=p2TS+kZI42S0AvaOsYniOb6t/idjm1L9ZjprfZRfN+k=;
	h=Subject:To:Cc:From:Date;
	b=zsVRqbVSl0ZjasYjFyYT7einbN5CyTn6584I5JXI4OTCaU6K/ElMkG8PtsHPnENqA
	 JrxUNstGNqQXLia5a+/gri1JOeqNdV0IPYao4CHuJ4/jXD1Y/e5+k+5kjCAOfNO64O
	 z9gkLnvbcM+DQbDnbIPBrZQfSSMO6/QTDlsF90nA=
Subject: FAILED: patch "[PATCH] dma-buf/dma-fence: Prevent misordering for error checks" failed to apply to 6.1-stable tree
To: phasta@kernel.org,christian.koenig@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:39:40 +0100
Message-ID: <2026121540-handwrite-briskly-1220@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 878c885830ef004a32e8974c4d1ae14e2ea30c5a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121540-handwrite-briskly-1220@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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


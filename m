Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349781;
	b=iRbQ+ObQ9yeeKzDZ+2M59lje6Tc5TyQoLb1OVwLZeDZX+fnFuwcBm+UTV4vfuLzkuM8D
	 2gWDgXjIOIdg6uBlvN3ZD3cYW+0pGa3boFNRyzussfDNyZe1cQ7wCTKFBJ+PIsdEtW8ba
	 th4iUnaH+FYZja2BEgdcf0l/FlAI6oarax6bEaJkZ3QWf3dlhK/fY8kWo+b2ODyQKs7tq
	 W+yhWdulYAzLTnGX9o3yu4QE/N0cToZQ9QlIvS5U/wpvAK4dTDpSqJcEa7+l1Q84RPvvN
	 DfDdST20eG251x0zTsbZ+UJqyXQ/30JUK58JJtZHRMj9haREL/zt9HBE8DWFo4qnqyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qqgOhADy05j5jrVS+MTvhb8HNgCCS1HEe4eER26GKmM=;
	b=jpyeTlReYX8J5mce5VYg0GuXh4EaEV/aJcYLPvXl15I+wnOkgs6pGtZLU/eaBs6OlrlL
	 SOxYhEP44opT9ve3VwW4uN/V8xji4gaNPkldjmwAStCTVWEwlobU7zFke6P4ZilHM7Ltw
	 t5dPyTuMjxHwi/rid1Ye35PiMRtfJqaCTA1kUzF4IGXvu03+GRNNFGi8rVipfNAu/+kv3
	 79SDtrVOMW+s80GFu58CZXU49p/1EoTs5DkMVA9nIIvnHaRd57Up1wdWsGINAuytmn01r
	 AECKv56CUV7SN6RfKF0G+N6rWqm+4pyhDF7sX7o+OUEzSHU8KClVBwAnqsxfsEvDyfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1yAg2y9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDC2606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1yAg2y9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128A01F000CE;
	Fri,  4 Dec 2026 02:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349781;
	bh=qqgOhADy05j5jrVS+MTvhb8HNgCCS1HEe4eER26GKmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c1yAg2y9i3BXT6XA6m2zVYgt5ZYh6+kszHwQLSmIqnryqauJ5OZmrozrh2r9WRSRR
	 3jySK/t+2HqtvHAGs+68gaP9mlED4GMWAkaQF4wr/dEUUwiMbmFzpDG5e1ZZRJYljO
	 1pQfzUQoHOIDzvgq4+qD1tgJTlxUMroL+xjhWlNN2UoGU3ghCYY9ySU5ce3r8w+nGq
	 nO3l8GjR9bf1IBFRiGSGj2Zk3r3y8AqZHW5agsXQNGT5TpSjv3As414q0AVe8DND6z
	 /F2Udlfpk3XrrSNp3nPfR9hNhZtref2Oc10FggK4ObtqPmADIultoEm9nc3yOorH73
	 8AdACRrnULS3Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/vc4: Rebuild the V3D interrupt mask on every power transition
Date: Thu,  3 Dec 2026 21:02:59 -0500
Message-ID: <20261204020212.1810068-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120235-jawed-uncouth-1b68@gregkh>
References: <2026120235-jawed-uncouth-1b68@gregkh>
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

From: Maíra Canal <mcanal@igalia.com>

[ Upstream commit 83dd19480c105c8bf96c93fb18b2ea554b44445d ]

The out-of-memory interrupt is armed once, by bin_bo_alloc(), when the
binner BO is allocated. vc4_irq_disable() masks it on the way down,
vc4_irq_enable() brings back only the render bits, and bin_bo_alloc() does
not run again for a binner BO that is still referenced. An overflow after
an autosuspend therefore raises nothing and the binner stalls, until the
hangcheck resets the GPU and arms the interrupt again.

Therefore, derive the out-of-memory bit in vc4_irq_enable() from whether a
binner BO exists, which is the condition bin_bo_alloc() was standing in
for.

While here, clear the complement of the wanted mask while enabling.
V3D_INTENA and V3D_INTDIS are set/clear registers and the driver only ever
set bits, so a source left enabled will stay enabled and can reach
vc4_irq(), which returns IRQ_NONE for anything outside the three bits it
handles.

Cc: stable@vger.kernel.org
Fixes: 35c8b4b2c0fe ("drm/vc4: Allocate binner bo when starting to use the V3D")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261111-vc4-irq-cleanup-v2-2-aa757bb742f2@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
[ sashal: Dropped the V3D_DRIVER_IRQS define hunk (not present here), and adapted to older APIs: vc4->is_vc5 instead of vc4->gen > VC4_GEN_4, synchronize_irq() instead of disable_irq(), and different comment wording in vc4_irq_reset(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_irq.c | 37 ++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_irq.c b/drivers/gpu/drm/vc4/vc4_irq.c
index 82ec892d3b5c2..2bbffc8f01f54 100644
--- a/drivers/gpu/drm/vc4/vc4_irq.c
+++ b/drivers/gpu/drm/vc4/vc4_irq.c
@@ -262,6 +262,7 @@ void
 vc4_irq_enable(struct drm_device *dev)
 {
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	u32 mask = V3D_INT_FLDONE | V3D_INT_FRDONE;
 
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return;
@@ -269,10 +270,18 @@ vc4_irq_enable(struct drm_device *dev)
 	if (!vc4->v3d)
 		return;
 
-	/* Enable the render done interrupts. The out-of-memory interrupt is
-	 * enabled as soon as we have a binner BO allocated.
+	/* Arming the OOM interrupt before there is a binner BO would raise an
+	 * interrupt nothing can clear.
 	 */
-	V3D_WRITE(V3D_INTENA, V3D_INT_FLDONE | V3D_INT_FRDONE);
+	if (vc4->bin_bo)
+		mask |= V3D_INT_OUTOMEM;
+
+	/* Clear any pending interrupts someone might have left around for us. */
+	V3D_WRITE(V3D_INTCTL, mask);
+
+	/* Enable our set of interrupts, masking out any others. */
+	V3D_WRITE(V3D_INTDIS, ~mask);
+	V3D_WRITE(V3D_INTENA, mask);
 }
 
 void
@@ -287,14 +296,14 @@ vc4_irq_disable(struct drm_device *dev)
 		return;
 
 	/* Disable sending interrupts for our driver's IRQs. */
-	V3D_WRITE(V3D_INTDIS, V3D_DRIVER_IRQS);
-
-	/* Clear any pending interrupts we might have left. */
-	V3D_WRITE(V3D_INTCTL, V3D_DRIVER_IRQS);
+	V3D_WRITE(V3D_INTDIS, ~0);
 
 	/* Finish any interrupt handler still in flight. */
 	synchronize_irq(vc4->irq);
 
+	/* Clear any pending interrupts we might have left. */
+	V3D_WRITE(V3D_INTCTL, ~0);
+
 	cancel_work_sync(&vc4->overflow_mem_work);
 }
 
@@ -340,16 +349,12 @@ void vc4_irq_reset(struct drm_device *dev)
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return;
 
-	/* Acknowledge any stale IRQs. */
-	V3D_WRITE(V3D_INTCTL, V3D_DRIVER_IRQS);
-
-	/*
-	 * Turn all our interrupts on.  Binner out of memory is the
-	 * only one we expect to trigger at this point, since we've
-	 * just come from poweron and haven't supplied any overflow
-	 * memory yet.
+	/* bin_bo_alloc() may arm OUTOMEM between the bin_bo check and the
+	 * INTDIS write in vc4_irq_enable(), which would then mask it again.
 	 */
-	V3D_WRITE(V3D_INTENA, V3D_DRIVER_IRQS);
+	scoped_guard(mutex, &vc4->bin_bo_lock) {
+		vc4_irq_enable(dev);
+	}
 
 	spin_lock_irqsave(&vc4->job_lock, irqflags);
 	vc4_cancel_bin_job(dev);
-- 
2.53.0


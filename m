Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350006;
	b=G6zeOGQK0NeOSv8byXr1h04lfmbVz4zaUHhA/AhwhErLN8u/vV+C1IKa2YzdDyY+5rBz
	 72vu+jZOzw5DXfgmMnwWZLhUiJOdbKVOwJNpelj+hOMLjujahCzRLCGq/GOTBY1NkLHA1
	 w9voNuikLnpTtdb9sJw+s5orAgUK6+g9EHjlM16y5mXv7OqdKPEIGTQN570a/wdEUexO+
	 cVibBEys7pas4ddN7JlQmo1l0DjC0GNYca2B/UQDxL4pCgfS9xLZdn+/OWpPSgAuNyi5e
	 +GEUDYQTp3BQ8+Q+ZmjCRbhepShn1M01nCNqwmAM+0cjsN2Q5zh74GJOFsMLmrPG3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wGbgrdhLOR1VSIrUL04K2Jkm1ykz462HaCBbH/e4DuU=;
	b=AuhZ8GSLZRC56lPTf8J+CreIpF0SFhwQfN36hDk2cd/T+wJ6Cwg32C8CnidPhAw/GAVg
	 h3NwcnuoEA5mIqXZncjiUW3PcM7sWVm+RH56jjzlY7d9RUbcZN0h4buDuxaRz49TyooIu
	 zMx0ZRiK0OyVa39ClDsFXmuKJGXG7k424A93JcNtwV568lBxCiN+EhyygQWuKJEI5a9Q0
	 i7lHwKAwmAlq5EvaPVRfqwtTTPYkxEnXrpHGK92FY9+92lXCg6eZSFfgmnr2SxQ9OU3Zw
	 mo9X3pQhFZE7oA9H06MyFC3D2RZL089+if6b760+vyfMCYic2Jyzn2BiWgblTeVvDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHKVJSkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C26606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHKVJSkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91841F000CE;
	Fri,  4 Dec 2026 02:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350006;
	bh=wGbgrdhLOR1VSIrUL04K2Jkm1ykz462HaCBbH/e4DuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iHKVJSkKcAir8ZJw/EWYOEznaJyU9gniB3RmCWoaUXXSHoSLZi73SqoCvJZh5+I1Y
	 fSIXfDmWkh+5iVVWhBa81U/VtAPFesiTfNl7oOhisvvxmeC/CIqOeRoEUOu61wOO/Q
	 fvTGumd9JH14t1QjvqVBWb2ZwUiUXxN689f6VrjGqlCKSk4JHi76EWXfLqUh3lqZLH
	 jKyaOcS4HJ6j8WznRnvEU8XDNj4QSD64fLGI8/357NVU0ndmvoXQJVYcIapIH9Xy3h
	 wgugLPdjrJ2riYeJl3oDE2D02g5oxZ+adXh+CguKojzA0PF+nH76jQnhxHvVsZ21Wa
	 B5v6T49cgT7Rw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/vc4: Rebuild the V3D interrupt mask on every power transition
Date: Thu,  3 Dec 2026 21:06:44 -0500
Message-ID: <20261204020559.1844022-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120238-monotone-dwelling-f29b@gregkh>
References: <2026120238-monotone-dwelling-f29b@gregkh>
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
[ sashal: Adapted to the older tree: vc4->gen > VC4_GEN_4 became vc4->is_vc5, disable_irq() became synchronize_irq(), and the context around the removed V3D_DRIVER_IRQS define and the old comment differs. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_irq.c | 37 ++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_irq.c b/drivers/gpu/drm/vc4/vc4_irq.c
index e1e50198d9698..c4578b2ac6157 100644
--- a/drivers/gpu/drm/vc4/vc4_irq.c
+++ b/drivers/gpu/drm/vc4/vc4_irq.c
@@ -264,6 +264,7 @@ void
 vc4_irq_enable(struct drm_device *dev)
 {
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	u32 mask = V3D_INT_FLDONE | V3D_INT_FRDONE;
 
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return;
@@ -271,10 +272,18 @@ vc4_irq_enable(struct drm_device *dev)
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
@@ -289,14 +298,14 @@ vc4_irq_disable(struct drm_device *dev)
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
 
@@ -342,16 +351,12 @@ void vc4_irq_reset(struct drm_device *dev)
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


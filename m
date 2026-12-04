Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349538;
	b=FWOs83UJ8mIe79RYmKgpCu04970irchfSiXxu169jRwcgzkwgJwuaJxv8oZHmAqhGR4j
	 uiMLx7rHIsD3Tj8uFdIb0m6DIL0r5WbhQ47P/ZEWAWi1eK7s/ereZeRFEh3UKfFODbXjI
	 uIIgrT7eHAS6MXfPfGzf7UTNS6r+9YRyAlJviWxZZjkuprUIn1LKSux1LFBHUWum2+HX4
	 54rBZ0TDtk/TDr+/j2NKjU16j1Yecny4wfAZkYPGwzHMq/Qgy3Me70SwcV6GPHII4f1iM
	 MGfPz/pMiThwie7LDnGXM0CvWBXRy1JQKF+2Q4PH9Tf06bbSf1bIpnj/geARPpMv1nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rd2bOFBU/ejFk+AnG/X0/SUw3Tput9BW5h4WtBFaZN0=;
	b=gymSqI6hVuw9dRloqrPk1kTpWum5DuOyM8C0x7GiHr6o9mk2m6ylxjzyA9SuTqYpHj0u
	 7Giy9sQWqCP8dHQN2Jz6Pg/uSLjlddtcP7cssZDBir7+vXaFMO0g91DFvLKUXxC/fpoV7
	 UaRrDBgRZdzPovPUdAiDoNcd7WHuiTN5kKtdCbC+oCvb+gQoUzzTrWu5wMdMJiAuGmvz7
	 BxdjgqFXPuiSXa5nesvmib9C/OwMlIaWj/f9zvh3r0HKz0Y7BI2BoAhUqg/HwKT9PMCDi
	 6wrZ49L+Y/QMxZavWl55QULKgKmvcbUbxZEgr3m+qdOc+u1/Iivxn2xsKkAvI6i+XJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ampihdIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E89606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ampihdIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3451F000CE;
	Fri,  4 Dec 2026 01:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349537;
	bh=rd2bOFBU/ejFk+AnG/X0/SUw3Tput9BW5h4WtBFaZN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ampihdIB7dtNe5Q+EBVzic8OeZiz9200F+75iyMegIxAtcEcLVZSEJxYy2QqXeZA3
	 vFn+mO+7HSX5NZwpTc/NThXXmO4V7HqHNQiEHK+fw9/ST6sp2VWVg0sRspYJBltxDR
	 wbtTQe36iUr/5cCW3Y4EPm06BnKmVs7o8LvkuFY8ZBklpCXTnFYDJSs4d6pR7kbSnH
	 D4/XXrrKSLFrFkpj54hjB70Q1yWyOS+Z1Fc5QEQyVQkmdc0Lvd7PvxYDGCaLJ+QVo9
	 YpOl8cSNC4G55A+UBomIVyG5TMxG3MA26nV0/NA/qIIJgwBhi2yRdy6RrI/kY3t9mg
	 Fd/8NQa9ZUyyQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/vc4: Rebuild the V3D interrupt mask on every power transition
Date: Thu,  3 Dec 2026 20:58:55 -0500
Message-ID: <20261204015813.1774709-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120222-yonder-create-fd5c@gregkh>
References: <2026120222-yonder-create-fd5c@gregkh>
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
[ sashal: Replaced disable_irq() with synchronize_irq() in the context of vc4_irq_disable(), and the removed V3D_DRIVER_IRQS macro hunk and an older comment text in vc4_irq_reset() were adjusted. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_irq.c | 37 ++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_irq.c b/drivers/gpu/drm/vc4/vc4_irq.c
index 7d783441ffe26..ac897393aab9f 100644
--- a/drivers/gpu/drm/vc4/vc4_irq.c
+++ b/drivers/gpu/drm/vc4/vc4_irq.c
@@ -266,6 +266,7 @@ void
 vc4_irq_enable(struct drm_device *dev)
 {
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	u32 mask = V3D_INT_FLDONE | V3D_INT_FRDONE;
 
 	if (WARN_ON_ONCE(vc4->gen > VC4_GEN_4))
 		return;
@@ -273,10 +274,18 @@ vc4_irq_enable(struct drm_device *dev)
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
@@ -291,14 +300,14 @@ vc4_irq_disable(struct drm_device *dev)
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
 
@@ -344,16 +353,12 @@ void vc4_irq_reset(struct drm_device *dev)
 	if (WARN_ON_ONCE(vc4->gen > VC4_GEN_4))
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


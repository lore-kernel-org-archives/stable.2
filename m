Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347816;
	b=fsnqQgF6ID/rLp99cAPsmnS4UZuxcTHYPruiq/cR5eSZXzDI+dJAYYlJtxHcbAxmcAzZ
	 D5BRbSb5mMb5fY0u3B0uf+UANraQ/gfgWFacAB6byZwHJsJJBgvScem3YW7Wqh9Krt7H/
	 plKGFYu/s8R3xfpR3fOfL6nb6l/glWm82aejOJQbgmJgegtVMn4zEW7ijZiraLNiL3AhU
	 bb2CSiFb8eBUcfA6RR2MjEfkoJaca9A6N1/kNpvo119mHRMnib53V5JbRvMRKBHmbIIfY
	 5zBcClD7rnMImeWkZMixjqddhU9JRax71+Mazl2aoFHPn0dFrRTDzcw/VwIzoZUNh8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hfSIn+6PcFbbcYnMmiEtt1J6KgSkTZAxloes1saLS7E=;
	b=TePgPtdcw+eqssa/JUoLJvjB3qwkT+7nKhCcr9jE/myUmAUo0DKpVekZ5+415QH0Xj6T
	 eWTZsLZZITZzKCyXSurhuKuBtV0SNEWPZqG2eAYGzVzEnbELlWDd1ftvm0BIUZxNMPK65
	 BwBDyu83QxNMcMQM3xA3JUpT5psaVNRKFrVl94QeFQ7vYn7mSach+O1S1c3agYsAyQOw7
	 zC5neZd5cTqpAO6Ukdh7b7kn0UNd0X807ap3/V6EHZY8pRw8BvLfAg2sbvQ7dLazUJLC1
	 FUg4Ipp9ZtbXwc50frQfejXD1ncjvOD4m26dAXXbahaNxtgBjzimvwcTnj00aymyweg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKx5gMEi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C666606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKx5gMEi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F321F00897;
	Fri,  4 Dec 2026 01:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347815;
	bh=hfSIn+6PcFbbcYnMmiEtt1J6KgSkTZAxloes1saLS7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lKx5gMEicfyNkexR30uhpKrvEuiJhnfmdd/wplESGqdlQnTIPD376NoSKgd5MhPME
	 iF7QPATNbptdMBKLC0t7e917qsTZwwFpYcKEW5ID8PGDt/KMg4qSrPLh7CLmdDZuyx
	 8G6l+qJYo4r4VtGhz7oj9/f99LSUQZ1Qli1fNh8FujNKkrv1EuahEf1DdNcbtoa6zm
	 ZJs94SJyd4i917u9juyHG9JgJl2x2WvFHWrSVeb5O0pXFp48xODuM57GTsCK2CH8Kk
	 Kvu9TUlzO0ixAK3WogAYSzmgRVfu3Bg4edbpAiB5X+tpibMp7yA5smJQLl+ReSeCfI
	 WxsDFoyo+Gz+g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/vc4: Look up the async page flip fence before committing the flip
Date: Thu,  3 Dec 2026 20:30:13 -0500
Message-ID: <20261204013004.1636142-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120252-corner-overreact-fdda@gregkh>
References: <2026120252-corner-overreact-fdda@gregkh>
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

[ Upstream commit f9fc6da01a290609428d308033143f1d96ab658f ]

vc4_async_page_flip_common() ignores dma_resv_get_singleton() failures.
By then the plane state already points at the new framebuffer, so the
flip is never completed. So, its state leaks, the vblank reference is
never dropped and the event is never sent.

Look up the fence before changing any state, so the error can be properly
returned to userspace.

Cc: stable@vger.kernel.org
Fixes: d19e00ee06a9 ("drm/vc4: crtc: Fix out of order frames during asynchronous page flips")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261114-vc4-async-flip-fixes-v2-3-d33cbe99ed5d@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index dc7c14ae642d5..d315ff38f9c7a 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -948,33 +948,22 @@ static void vc4_async_page_flip_fence_cb(struct dma_fence *fence,
 	queue_work(vc4_crtc->async_flip_wq, &flip_state->work);
 }
 
-static int vc4_async_set_fence_cb(struct drm_device *dev,
-				  struct vc4_async_flip_state *flip_state)
+static void vc4_async_set_fence_cb(struct vc4_async_flip_state *flip_state)
 {
-	struct drm_framebuffer *fb = flip_state->fb;
-	struct drm_gem_dma_object *dma_bo = drm_fb_dma_get_gem_obj(fb, 0);
 	struct vc4_crtc *vc4_crtc = to_vc4_crtc(flip_state->crtc);
-	int ret;
 
 	INIT_WORK(&flip_state->work, vc4_async_page_flip_work);
 
-	ret = dma_resv_get_singleton(dma_bo->base.resv, DMA_RESV_USAGE_READ,
-				     &flip_state->fence);
-	if (ret)
-		return ret;
-
 	if (flip_state->fence &&
 	    !dma_fence_add_callback(flip_state->fence, &flip_state->cb,
 				    vc4_async_page_flip_fence_cb))
-		return 0;
+		return;
 
 	/* No fence or the fence has already signaled. Complete the flip
 	 * immediately, after earlier queued flips.
 	 */
 	flush_workqueue(vc4_crtc->async_flip_wq);
 	vc4_async_page_flip_work(&flip_state->work);
-
-	return 0;
 }
 
 static int
@@ -983,14 +972,22 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 			   struct drm_pending_vblank_event *event,
 			   uint32_t flags)
 {
-	struct drm_device *dev = crtc->dev;
+	struct drm_gem_dma_object *dma_bo = drm_fb_dma_get_gem_obj(fb, 0);
 	struct drm_plane *plane = crtc->primary;
 	struct vc4_async_flip_state *flip_state;
+	int ret;
 
 	flip_state = kzalloc(sizeof(*flip_state), GFP_KERNEL);
 	if (!flip_state)
 		return -ENOMEM;
 
+	ret = dma_resv_get_singleton(dma_bo->base.resv, DMA_RESV_USAGE_READ,
+				     &flip_state->fence);
+	if (ret) {
+		kfree(flip_state);
+		return ret;
+	}
+
 	drm_framebuffer_get(fb);
 	flip_state->fb = fb;
 	flip_state->crtc = crtc;
@@ -1016,7 +1013,7 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	 */
 	drm_atomic_set_fb_for_plane(plane->state, fb);
 
-	vc4_async_set_fence_cb(dev, flip_state);
+	vc4_async_set_fence_cb(flip_state);
 
 	/* Driver takes ownership of state on successful async commit. */
 	return 0;
-- 
2.53.0


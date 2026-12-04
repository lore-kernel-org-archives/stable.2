Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347931;
	b=VzYm0W6vpAS5UiErI3V4L2OV4WvjumIMlYlEXJQ9N87xx1Y4xJvVM1Mk25Ybu9cjPRbO
	 3yf8+sDuOBYRghwmdhINQRsbjD2ngDBFb4GIPSseYhXWY4Bqo0+3eajbZM8NxuxZkcJtd
	 VVFC9hX3CJ2TT+Y+OOYc/AtRmpLtvcTIZQJoaSW5RjHdxegd12SmHa6YisBJsqJRlzVpG
	 lAGletadAuGoJFxhcU75THBV5oZNBGUJ+nNvYG0AKPVdReEVa3scmM8AdXEvtr7bCSu/U
	 Fo+7R0ZdbgQAurMvu8aWH8Mny0+zhRvY46mHizqPqYMXqdM0QAcHcYva8yhKBeU8OfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o6JMfVuYGar4mFOdGOflmlO3JLRhVyGdhpmq4n0Uitg=;
	b=3sNcv9as1PLUzcBaEv7NvtA1KdHEyWm+REzho5vFOUjDwWEF5mEVQaifUj/TWhkwRAb3
	 J7kNuXwFJ1AJb8+4N4OX6u5UXYa5ngSni4vxd6aHuD6h6cHudo0ovKWGfpUKU5sohClNG
	 L52EMUOZj+XEU2yM6J0fEy3M1zDi/rz8+xZCVqdlcm/0A+akxcUIE/ZDvSscsCMarQvTO
	 rsEAH/p4jIledvjX5AzLyVrTVsTDUbHa6m4v7G0akHj9QhgVbvtg334dKDSFyAERNWbsc
	 X8P8VZR1Z+xHQockLxD4CjpMl4m+btvcUIvC41lJWidb3fjepRlmziudtWEdYMgtIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C73q8bYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4DB606A6A7
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C73q8bYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36E641F00935;
	Fri,  4 Dec 2026 01:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347930;
	bh=o6JMfVuYGar4mFOdGOflmlO3JLRhVyGdhpmq4n0Uitg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C73q8bYGKZtNjbwkzccJW213my2GyO9h2WsJkuN1P0TKcpRu+hpE3Z03pSPl2/DrY
	 UxG0IKtxMvJ4dL1AbqJa9NU25mWWWSQxPjnhOCGm4ZcxfefX+zNAqi8Z2FdGmXSC1d
	 OL5IFuT8LALtj06TlJcKYA3IAPT9I5YsTDxNCCXXJtj8V5PGi74xzVyILj0wnG1cot
	 qezIrsC8ZVV/j4kj+/taa+wnGOOvl7CrcIOL/LKtrVOY90HGhk+U5W1qBsfpSTVfnL
	 u8VTMMqHF4f8M14Uav42O0KFI5ObAMOpc37fm/+voiMa50seShglmY5H1uecJ8gqRQ
	 Zn83O4CNuH/jQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Melissa Wen <mwen@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/3] drm/vc4: Use DMA Resv to implement VC4 wait BO IOCTL
Date: Thu,  3 Dec 2026 20:32:06 -0500
Message-ID: <20261204013159.1635852-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120248-backspin-pueblo-432c@gregkh>
References: <2026120248-backspin-pueblo-432c@gregkh>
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

[ Upstream commit 21bd85f82ec20ddfc65ae999f49356c86fb68a8d ]

Since the BOs used by VC4 have DMA Reservation Objects attached to
them, waiting for seqnos to check BO availability is unnecessary.
Instead, `drm_gem_dma_resv_wait()` can be used.

Signed-off-by: Maíra Canal <mcanal@igalia.com>
Reviewed-by: Melissa Wen <mwen@igalia.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20241220134204.634577-3-mcanal@igalia.com
Stable-dep-of: 43b85636ea0d ("drm/vc4: Drop BO usecnt before releasing the old FB")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_gem.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_gem.c b/drivers/gpu/drm/vc4/vc4_gem.c
index 663426844d16e..c2977adfbbc03 100644
--- a/drivers/gpu/drm/vc4/vc4_gem.c
+++ b/drivers/gpu/drm/vc4/vc4_gem.c
@@ -1112,8 +1112,10 @@ vc4_wait_bo_ioctl(struct drm_device *dev, void *data,
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
 	int ret;
 	struct drm_vc4_wait_bo *args = data;
-	struct drm_gem_object *gem_obj;
-	struct vc4_bo *bo;
+	unsigned long timeout_jiffies =
+		usecs_to_jiffies(div_u64(args->timeout_ns, 1000));
+	ktime_t start = ktime_get();
+	u64 delta_ns;
 
 	if (WARN_ON_ONCE(vc4->gen > VC4_GEN_4))
 		return -ENODEV;
@@ -1121,17 +1123,18 @@ vc4_wait_bo_ioctl(struct drm_device *dev, void *data,
 	if (args->pad != 0)
 		return -EINVAL;
 
-	gem_obj = drm_gem_object_lookup(file_priv, args->handle);
-	if (!gem_obj) {
-		DRM_DEBUG("Failed to look up GEM BO %d\n", args->handle);
-		return -EINVAL;
-	}
-	bo = to_vc4_bo(gem_obj);
+	ret = drm_gem_dma_resv_wait(file_priv, args->handle,
+				    true, timeout_jiffies);
 
-	ret = vc4_wait_for_seqno_ioctl_helper(dev, bo->seqno,
-					      &args->timeout_ns);
+	/* Decrement the user's timeout, in case we got interrupted
+	 * such that the ioctl will be restarted.
+	 */
+	delta_ns = ktime_to_ns(ktime_sub(ktime_get(), start));
+	if (delta_ns < args->timeout_ns)
+		args->timeout_ns -= delta_ns;
+	else
+		args->timeout_ns = 0;
 
-	drm_gem_object_put(gem_obj);
 	return ret;
 }
 
-- 
2.53.0


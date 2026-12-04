Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343942;
	b=iMpYR9WTsJF22LX5yqj3TCofUsOWHdtYp4nQZEp+CbwQJsq007ZBCwF6qDMAATbzx9Dv
	 lHCWbBbqg7QNFdpiBY9KlF58VOBeVA5SdFLQOOtS3SO8VbFdX09HjP3zNvoytpJVc6OLH
	 s36stZTohI8DUfuU+6z5t3I7VuYtuIzoqJPdjkvdlv5NogJ7bO30QWNMs0MyxDLsC6HKN
	 a+wOxX7ehT8l+fk643+a6A+Fj5+dH6H5jLUdH8WeAga3QTGGqQgT9/5CTsMKf31Uy7TSq
	 rfUuzAtfG9tGSFI9HQGnsvrseOWDHN7GHhBA30zjdAS+EY9s9wGDu+Jnxzi3kNkFzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kGUREOhq2/7SDbVciAYCPPfMx3zwIkJf63yNlyzorug=;
	b=wE5BavBL1Nuvn3Lre9mZI7msUMOi1IQoFCHJ97uVH8DpBfgZGtEeZp6hsKbxtA7T1BEv
	 VZJWTnok3pF80ZTPvkL7l9tfueHwaUsYiMMuLsZJ73GQGr2CjWc/aS9xsh2bbxGzOTQTO
	 0mpMNNWaEilvqZFe88JCymnAEHJELX/HtXEdee1lF4gE9YfAYdGvmZ6PCyJSFNU9FG5Hx
	 lrTRMqCTNx6wDoKRk4gfwTGzMH1IyH/rE9ZhJQI1jlIn194Wi8jCpWp/XdXazZkq1/GCx
	 YGEndJ7IG0LQ9VSD3HbVIyJIcCQQ4JsLf0uDRoT/aa3nVOkCb7Zeu2vYWOubJi8uY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1Os8my+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E776D606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1Os8my+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D3C1F000CE;
	Fri,  4 Dec 2026 00:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343941;
	bh=kGUREOhq2/7SDbVciAYCPPfMx3zwIkJf63yNlyzorug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h1Os8my+EHqxO81MhOtZv/UaWdJixs9q/erOAF9QukXVtCKHzkEap/gFOwFbJ/pa9
	 AFt0LXcZ8vE2BnYW85kopATobdLyHoeTSqBSf7QEZdO2kKnBigOj5YaaiDJWDMHnWf
	 +a9wXpDdbFhmWjw7pjpDUzwFpKxkrQVLI0vOIZyFNLdDdLcu04LxSOTn5YFMsSey8F
	 LVBQBjuIezg2ITHIjmAEILO5Ib2ImHGXa/lJG50FJDzlli3pGny9RnU3CCanRZNDor
	 6vascz1+JESO66Ikb+mnb1r3J4qcsHvSK+nSBhV+pFFObyXnQurnZGgqM7U8jGtbfD
	 c+ZDW9phrALnQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] drm/i915/display: Flush the fbdev frontbuffer
Date: Thu,  3 Dec 2026 19:25:38 -0500
Message-ID: <20261204002525.1451413-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204002525.1451413-1-sashal@kernel.org>
References: <2026120217-encore-strangle-1e1f@gregkh>
 <20261204002525.1451413-1-sashal@kernel.org>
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

From: Jouni Högander <jouni.hogander@intel.com>

[ Upstream commit f1f5942c3fdac3bb553d0019f60d11ca35f9b836 ]

fbdev invalidates on set_par, blank, pan_display and restore, but never
flushes. On i915, unrelated rendering may clear the bits; Xe has no
ORIGIN_CS invalidation, so PSR and FBC can remain disabled indefinitely.

Flush after these operations; they are already complete.

Fixes: 44e694958b95 ("drm/xe/display: Implement display support")
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: <stable@vger.kernel.org> # v6.8+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261102100051.272137-5-jouni.hogander@intel.com
(cherry picked from commit ab965cbc781e4f4f8f81e48d01e0a0d78c94d369)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_fbdev.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_fbdev.c b/drivers/gpu/drm/i915/display/intel_fbdev.c
index 780d44a8228c0..1572c64da7e5d 100644
--- a/drivers/gpu/drm/i915/display/intel_fbdev.c
+++ b/drivers/gpu/drm/i915/display/intel_fbdev.c
@@ -80,9 +80,10 @@ static struct intel_frontbuffer *to_frontbuffer(struct intel_fbdev *ifbdev)
 	return ifbdev->fb->frontbuffer;
 }
 
-static void intel_fbdev_invalidate(struct intel_fbdev *ifbdev)
+/* The console operation has already completed, hence flush not invalidate. */
+static void intel_fbdev_flush(struct intel_fbdev *ifbdev)
 {
-	intel_frontbuffer_invalidate(to_frontbuffer(ifbdev), ORIGIN_CPU);
+	intel_frontbuffer_flush(to_frontbuffer(ifbdev), ORIGIN_CPU);
 }
 
 FB_GEN_DEFAULT_DEFERRED_IOMEM_OPS(intel_fbdev,
@@ -96,7 +97,7 @@ static int intel_fbdev_set_par(struct fb_info *info)
 
 	ret = drm_fb_helper_set_par(info);
 	if (ret == 0)
-		intel_fbdev_invalidate(ifbdev);
+		intel_fbdev_flush(ifbdev);
 
 	return ret;
 }
@@ -108,7 +109,7 @@ static int intel_fbdev_blank(int blank, struct fb_info *info)
 
 	ret = drm_fb_helper_blank(blank, info);
 	if (ret == 0)
-		intel_fbdev_invalidate(ifbdev);
+		intel_fbdev_flush(ifbdev);
 
 	return ret;
 }
@@ -121,7 +122,7 @@ static int intel_fbdev_pan_display(struct fb_var_screeninfo *var,
 
 	ret = drm_fb_helper_pan_display(var, info);
 	if (ret == 0)
-		intel_fbdev_invalidate(ifbdev);
+		intel_fbdev_flush(ifbdev);
 
 	return ret;
 }
@@ -290,7 +291,7 @@ static void intelfb_restore(struct drm_fb_helper *fb_helper)
 {
 	struct intel_fbdev *ifbdev = to_intel_fbdev(fb_helper);
 
-	intel_fbdev_invalidate(ifbdev);
+	intel_fbdev_flush(ifbdev);
 }
 
 static const struct drm_fb_helper_funcs intel_fb_helper_funcs = {
-- 
2.53.0


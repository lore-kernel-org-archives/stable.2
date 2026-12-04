Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351198;
	b=QFVFTSrXW0Rp/LCu+bWuWXMWBABekpS2FwkJ85uAD1tqPNE7U6WF72WkTYtf/malKIzp
	 Bga0k2Wig0bXLtb0m9l/uz+VGJH/RyNlgKbgB/y0jj4fi5KAD4DDWB97ZNYkAyr/DQsP1
	 6A5cQfSMXwsZLF7gFWSRFAhgva4tl2R9QIelWtLxXY16hQUE0wQp+Q6JTydtoVqdusSJ5
	 oPD6jsPblFVGHt3/2LT4yZxnAyDvIQ+cbUB8gpFh+mRupk2j9bREAfbIFq83CtlP/6YOG
	 sdH7X5nzI8C44LGbEVFLwHWdvbM3ZgpyoR3n/TnNeezLyDUKc4E4832iPUHKdwBVMOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ajWBJny4cog9mj6uMNzIEsg6RcWz5MhbTCAzEz8SZ3k=;
	b=ZXwhHkAfYfG1aqFZZu12N2XRIZngKJ4z5j+0WFF5qUOCPx0IB0ERPyW/DBoLLagRl1LF
	 25CLH6jVsgcHsbTHU7GUBVTltvg9tx88lNz+uPcrkqLU+fB5AB+b/pnQCbmphQTvOVaXK
	 NrqrgBSjdHWPq1m5QfphQ7a4sqhwDgVUMezoudS+eUxnijj1UO0zWVdEszzaPQg6XZoqc
	 plpI14VdRFK9XgVVI1SoxNfRiuLC0AuA1Im5uFKNnGnPGQQOuTKJPzdDfMfXoJPBJPlBd
	 rVBU8Gtdb1tfpXlhrf8czqxD8JeU7CBjiABcxccPC0f2Zt5WRWE6F/fnBiC90OXclRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEO1xHTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAAA606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEO1xHTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11BF31F000C2;
	Fri,  4 Dec 2026 02:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351197;
	bh=ajWBJny4cog9mj6uMNzIEsg6RcWz5MhbTCAzEz8SZ3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OEO1xHTMJU1LORh8EydzbUg3MYGYD9+p90jdSuQC/Lh7/nogQH8mC7NfPtNwgyvjh
	 msDyZ+bYVa6fRy4MTXlrsuxnIJu82TWo1rq3LDjj+DNhmeU+zDQYhlZVycgIcqGt/C
	 SSFARsmaAH8xmziH3aSG/K5Oeiwi0e02UdRWRtnTzN5As7gvQMDUu5H5G5DejYZ5Fq
	 paxlMWkxSmvmUfPAxehjCBrCtJvPcZlsuVdNPuXG0JoSksR0Wlme1fDtI5rKFqsG7a
	 MJUNIneV9zMsrDBbyxaBzGwE+vkFx+n+XlUahE3eadm9aga0SXY09zS5rKJe7ogHAT
	 mnwq/6lKqgBow==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/vmwgfx: log MOB limits outside the manager spinlock
Date: Thu,  3 Dec 2026 21:26:35 -0500
Message-ID: <20261204022539.2056964-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120201-renewal-trapping-7826@gregkh>
References: <2026120201-renewal-trapping-7826@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Zack Rusin <zack.rusin@broadcom.com>

[ Upstream commit eee4285a8c3c918bbd21791e17f2bb261a709792 ]

vmw_gmrid_man_get_node reports MOB limit expansion and allocation
failures through vmw_host_printf while holding gman->lock. The helper
formats its messages with GFP_KERNEL allocations, which may sleep.

KDE startup and desktop mode changes can reach this path, producing
"BUG: sleeping function called from invalid context" from kvasprintf()
while the manager spinlock is held. That's likely a separate bug
because KDE shouldn't be using that much memory but to debug
that properly stop filling kernel logs with warnings.

Defer both host messages until after dropping the spinlock. Capture the
failed allocation's page limit and roll back its accounting while locked,
then report the error and free the resource after unlocking. Use
drm_warn for the guest messages so they identify the device.

Fixes: cfdc3458db8a ("drm/vmwgfx: Be a lot more flexible with MOB limits")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Link: https://patch.msgid.link/20261029215700.3009996-1-zack.rusin@broadcom.com
[ sashal: Replaced the missing vmw_priv_from_ttm() helper with container_of() on bo->bdev, and kept the older kmalloc(sizeof(**res)), num_pages accounting and "kB" log strings. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c | 55 ++++++++++++-------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c b/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c
index b9e5c8cd31001..5b16985e22c63 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c
@@ -55,8 +55,11 @@ static int vmw_gmrid_man_get_node(struct ttm_resource_manager *man,
 				  const struct ttm_place *place,
 				  struct ttm_resource **res)
 {
+	struct vmw_private *vmw = container_of(bo->bdev, struct vmw_private, bdev);
 	struct vmwgfx_gmrid_man *gman = to_gmrid_manager(man);
-	int id;
+	u32 max_gmr_pages = 0;
+	bool mob_overflow = false;
+	int id, ret = 0;
 
 	*res = kmalloc(sizeof(**res), GFP_KERNEL);
 	if (!*res)
@@ -86,43 +89,53 @@ static int vmw_gmrid_man_get_node(struct ttm_resource_manager *man,
 			const unsigned long max_graphics_pages = totalram_pages() / 2;
 			uint32_t new_max_pages = 0;
 
-			DRM_WARN("vmwgfx: mob memory overflow. Consider increasing guest RAM and graphicsMemory.\n");
-			vmw_host_printf("vmwgfx, warning: mob memory overflow. Consider increasing guest RAM and graphicsMemory.\n");
+			mob_overflow = true;
+			drm_warn(&vmw->drm,
+				 "vmwgfx: mob memory overflow. Consider increasing guest RAM and graphicsMemory.\n");
 
 			if (gman->max_gmr_pages > (max_graphics_pages / 2)) {
-				DRM_WARN("vmwgfx: guest requires more than half of RAM for graphics.\n");
+				drm_warn(&vmw->drm,
+					 "vmwgfx: guest requires more than half of RAM for graphics.\n");
 				new_max_pages = max_graphics_pages;
 			} else
 				new_max_pages = gman->max_gmr_pages * 2;
 			if (new_max_pages > gman->max_gmr_pages && new_max_pages >= gman->used_gmr_pages) {
-				DRM_WARN("vmwgfx: increasing guest mob limits to %u kB.\n",
-					 ((new_max_pages) << (PAGE_SHIFT - 10)));
+				drm_warn(&vmw->drm,
+					 "vmwgfx: increasing guest mob limits to %u kB.\n",
+					 new_max_pages << (PAGE_SHIFT - 10));
 
 				gman->max_gmr_pages = new_max_pages;
 			} else {
-				char buf[256];
-				snprintf(buf, sizeof(buf),
-					 "vmwgfx, error: guest graphics is out of memory (mob limit at: %ukB).\n",
-					 ((gman->max_gmr_pages) << (PAGE_SHIFT - 10)));
-				vmw_host_printf(buf);
-				DRM_WARN("%s", buf);
-				goto nospace;
+				max_gmr_pages = gman->max_gmr_pages;
+				gman->used_gmr_pages -= (*res)->num_pages;
+				ret = -ENOSPC;
+				goto out_unlock;
 			}
 		}
 	}
 
 	(*res)->start = id;
 
+out_unlock:
 	spin_unlock(&gman->lock);
-	return 0;
 
-nospace:
-	gman->used_gmr_pages -= (*res)->num_pages;
-	spin_unlock(&gman->lock);
-	ida_free(&gman->gmr_ida, id);
-	ttm_resource_fini(man, *res);
-	kfree(*res);
-	return -ENOSPC;
+	/* Host logging allocates with GFP_KERNEL and must run unlocked. */
+	if (mob_overflow)
+		vmw_host_printf("%s",
+				"vmwgfx, warning: mob memory overflow. Consider increasing guest RAM and graphicsMemory.\n");
+	if (ret) {
+		char buf[256];
+
+		snprintf(buf, sizeof(buf),
+			 "vmwgfx, error: guest graphics is out of memory (mob limit at: %ukB).\n",
+			 max_gmr_pages << (PAGE_SHIFT - 10));
+		vmw_host_printf("%s", buf);
+		drm_warn(&vmw->drm, "%s", buf);
+		ida_free(&gman->gmr_ida, id);
+		ttm_resource_fini(man, *res);
+		kfree(*res);
+	}
+	return ret;
 }
 
 static void vmw_gmrid_man_put_node(struct ttm_resource_manager *man,
-- 
2.53.0


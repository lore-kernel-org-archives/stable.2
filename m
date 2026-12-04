Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350325;
	b=vCRCFKAxngdpilzBr57/+XyIpWiBOdhEr9VhVR8qZ+3OPptsvf6QRG0Svpb91glrv0si
	 nW/T9KRXkvBXV2yKlbZtRqiVwooLrAAm1Tw5rqZJ6eLjb5Y0/13TAmLBBm9u0fJm/dB70
	 e9/mWliMQ1RTChkfczxi7xwRwYMcJxBJPEHoz/lE/IwQ/h9khegmzsaDLxJ/N6wjPKxuj
	 LWWGLVnryYc0VpOO0NaCj/CKf8AmyVpwB9mLKMdyJqm2M3SG0CWlM47uXpihU3wTw4dBV
	 Nh0sWIpI+PbAM/aeFZIETSTZOYTns59GjDJSgjeBoBbnYsrgwOOVS/TOkuYZ9cNGY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0PR0UQxBvOWoQjxAKWHXaqTL1A0/UVBg6hbPHE2RPOg=;
	b=gTzrYePmoRZBp0NLfuSiR2kmGk8p1FogYEi9Z1NjEitLvj4nH5aZwruiBh64wkG71NOJ
	 tR6GK22KAzJiYovBXnVbSxvCRvPdTjViVjDl09oUxVdAFkKyc6oIK4hqO8M2UkWF+7C7T
	 RmjBo2O/87kdwtfFXLiyMv1Z0ZmnAKFkpKqCk24u7WqA08UG+S51pSK97J7N32Ij0eWDJ
	 +iBnDhEykxulizheqmArut8OaD4UA7IeeB+2ah3jQ0V38DrsG/hd8r0zGApL+GJg9l14b
	 i0yQ/zYx5n6rAtwdLC54e9Pj9TQY35Ezf2lAa8Iz1Fcnz/b/b2j7WtsKnkJX7Mj5iEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz1Ibti7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B5F606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz1Ibti7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13A6B1F000C2;
	Fri,  4 Dec 2026 02:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350324;
	bh=0PR0UQxBvOWoQjxAKWHXaqTL1A0/UVBg6hbPHE2RPOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cz1Ibti7/HrbK6HtiwvHQSpomRk3h2YhEiDJzqN3fEQg/VVLP+zWIc/49QDLrf6bv
	 XIS4dGZAsnSm5555W8acqx94PeI9xUNyKIR8ek0lDrYNlN8kdoUXt+zZZopjZFGFTl
	 ytUB9EruPiIuQ6TGuGE7D4VWyAV7csXWpEvImT7Zs+HKqH9ZVHqKdrPZkTvHgm+Peb
	 Gly04OPJe7lsOzeh7GjnAYFY6SbXrYW0Bw782xylhwfzW9zj+f8IJaTzcWajes18VY
	 dHiZQACRRwnDRc+UacSOpbwWRS/c5TjfJI7wl7GLH15CUYf8l/PzoiQvuMv6NSP2E2
	 8JLeIAuoNvr9Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Martin Krastev <krastevm@vmware.com>,
	Zack Rusin <zackr@vmware.com>,
	Maaz Mombasawala <mombasawalam@vmware.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] drm/vmwgfx: Fix frame-size warning in vmw_mksstat_add_ioctl
Date: Thu,  3 Dec 2026 21:12:01 -0500
Message-ID: <20261204021120.1903244-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120236-drool-cupbearer-6389@gregkh>
References: <2026120236-drool-cupbearer-6389@gregkh>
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

From: Martin Krastev <krastevm@vmware.com>

[ Upstream commit 3280706369f636cc6fc959a9842df5707c7fd85f ]

Function vmw_mksstat_add_ioctl allocates three big arrays on stack.
That triggers frame-size [-Wframe-larger-than=] warning. Refactor
that function to use kmalloc_array instead.

v2: Initialize page to null to avoid possible uninitialized use of it,
    spotted by the kernel test robot <lkp@intel.com>

Signed-off-by: Martin Krastev <krastevm@vmware.com>
Reviewed-by: Zack Rusin <zackr@vmware.com>
Reviewed-by: Maaz Mombasawala <mombasawalam@vmware.com>
Signed-off-by: Zack Rusin <zackr@vmware.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20221022040236.616490-3-zack@kde.org
Stable-dep-of: 9725b0454e65 ("drm/vmwgfx: bound MKSSTAT lengths before rounding to pages")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c | 43 +++++++++++++++++++----------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
index 8d56ca059ff75..c3c9a36dfddd2 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
@@ -1014,8 +1014,6 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 
 	struct vmw_private *const dev_priv = vmw_priv(dev);
 
-	struct page *page;
-	MKSGuestStatInstanceDescriptor *pdesc;
 	const size_t num_pages_stat = PFN_UP(arg->stat_len);
 	const size_t num_pages_info = PFN_UP(arg->info_len);
 	const size_t num_pages_strs = PFN_UP(arg->strs_len);
@@ -1023,10 +1021,13 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 	long nr_pinned_stat;
 	long nr_pinned_info;
 	long nr_pinned_strs;
-	struct page *pages_stat[ARRAY_SIZE(pdesc->statPPNs)];
-	struct page *pages_info[ARRAY_SIZE(pdesc->infoPPNs)];
-	struct page *pages_strs[ARRAY_SIZE(pdesc->strsPPNs)];
+	MKSGuestStatInstanceDescriptor *pdesc;
+	struct page *page = NULL;
+	struct page **pages_stat = NULL;
+	struct page **pages_info = NULL;
+	struct page **pages_strs = NULL;
 	size_t i, slot;
+	int ret_err = -ENOMEM;
 
 	arg->id = -1;
 
@@ -1054,13 +1055,23 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 
 	BUG_ON(dev_priv->mksstat_user_pages[slot]);
 
+	/* Allocate statically-sized temp arrays for pages -- too big to keep in frame */
+	pages_stat = (struct page **)kmalloc_array(
+		ARRAY_SIZE(pdesc->statPPNs) +
+		ARRAY_SIZE(pdesc->infoPPNs) +
+		ARRAY_SIZE(pdesc->strsPPNs), sizeof(*pages_stat), GFP_KERNEL);
+
+	if (!pages_stat)
+		goto err_nomem;
+
+	pages_info = pages_stat + ARRAY_SIZE(pdesc->statPPNs);
+	pages_strs = pages_info + ARRAY_SIZE(pdesc->infoPPNs);
+
 	/* Allocate a page for the instance descriptor */
 	page = alloc_page(GFP_KERNEL | __GFP_ZERO);
 
-	if (!page) {
-		atomic_set(&dev_priv->mksstat_user_pids[slot], 0);
-		return -ENOMEM;
-	}
+	if (!page)
+		goto err_nomem;
 
 	/* Set up the instance descriptor */
 	pdesc = page_address(page);
@@ -1075,9 +1086,8 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 		ARRAY_SIZE(pdesc->description) - 1);
 
 	if (desc_len < 0) {
-		atomic_set(&dev_priv->mksstat_user_pids[slot], 0);
-		__free_page(page);
-		return -EFAULT;
+		ret_err = -EFAULT;
+		goto err_nomem;
 	}
 
 	reset_ppn_array(pdesc->statPPNs, ARRAY_SIZE(pdesc->statPPNs));
@@ -1118,6 +1128,7 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 
 	DRM_DEV_INFO(dev->dev, "pid=%d arg.description='%.*s' id=%zu\n", current->pid, (int)desc_len, pdesc->description, slot);
 
+	kfree(pages_stat);
 	return 0;
 
 err_pin_strs:
@@ -1132,9 +1143,13 @@ int vmw_mksstat_add_ioctl(struct drm_device *dev, void *data,
 	if (nr_pinned_stat > 0)
 		unpin_user_pages(pages_stat, nr_pinned_stat);
 
+err_nomem:
 	atomic_set(&dev_priv->mksstat_user_pids[slot], 0);
-	__free_page(page);
-	return -ENOMEM;
+	if (page)
+		__free_page(page);
+	kfree(pages_stat);
+
+	return ret_err;
 }
 
 /**
-- 
2.53.0


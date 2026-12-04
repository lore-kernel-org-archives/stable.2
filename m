Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353774;
	b=xn8IaqtAYn+UzqLQlGiUbXZD9/yrd+lolHfX5h9Oe46q9ijZG3ycTSSIKK6Wla8B4QEM
	 02qlIJ4mXpa73Cre40kpMM2fVvveD8qwOrQveFaDVeJ8TDcXk1XTlB4CFrMLA8RSxg4uh
	 L+LxMmcdo7ScaU6Ri01vTwS0OuV8BeJZ0FOV9NNUTIbY1dwhhjqSoSFiZ5zqP1UL1vimJ
	 gSWmxNc7GIRT9+y0t+sI/OZIsAyn/BbIFMC2A44Z4u2AWJmrsnPQaEqaBrq7vbeV2U6on
	 NGd7UOZmoJHpW0qF+yIxUQadnOkG2k94jLf/4anz5uuIJTjHUMQo2SC8jWgTRcEMmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zt9+mmd9jBOA3r1f33GTZoaOazyFgtvZVDvQU41FSEM=;
	b=UdnGGKTsC+W4aX+sCimhF1wxi+u+uL5J67CAN482XoGhxfzbTXZ23gN0mC2QRBFYtZOg
	 Nx/6qq5MVztCdRQZ4OLJqFb5w1i6P2M2AMAjElZ6+HJN5HLwLheYgrkMGs2a4O+t9M3jQ
	 qtY2KJWi039E61GaIgYvg/Xh0HPXpsV3e7hJpHLzhM81sXz+zB0Ep+B2VXlNH05r1Ks5P
	 9CoGQ0s+WcmoviGT/RrmpaHbcSyI47p8mjtrvgEkgzaO7eFR7xESyO+NAl5ZNUGrO5s9q
	 Gk9/+N+fITR96gwDZ/srrVo29impdoJmNf9AP5XcB9XwYWvPBi35npOSdyUzVpgkaGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNULgVkx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D721606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNULgVkx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8481F000C2;
	Fri,  4 Dec 2026 03:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353774;
	bh=Zt9+mmd9jBOA3r1f33GTZoaOazyFgtvZVDvQU41FSEM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bNULgVkxDhcAl3wIDasoPUb2WTlVmtsRtghVZBywqmikxj1CXQ1tZkuxpKvViJJUL
	 8VgWd/afqA2O9XSoaGh4K5zQC61+DNAsAS3YDzAQoXizxSw2WIW0jTXsoBYlvaLt+7
	 PzycM4zSYsKjLAO8vbx5et8HQA9AaErvq+SEs3kBQBfagh7P+QiBtLpsSyffPuPOUW
	 od4SiYEie+zm27TOtUf70jDPlo+7ExGmSM9TBrMjEhBlFIC0A3m1t25GJM2jujyG+c
	 JejF/pUa26UP/PsxzefaqOTRaKm/7L6KZ0kFflP2Iw5nJYhRh8WWpWSjKtDi9N4mSP
	 ENRMr7DJi3TYA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl
Date: Thu,  3 Dec 2026 22:09:32 -0500
Message-ID: <20261204030911.2305928-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120228-produce-outspoken-1b00@gregkh>
References: <2026120228-produce-outspoken-1b00@gregkh>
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

From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>

[ Upstream commit 30131b82b062180183a09a97183a944fadab72ee ]

vmw_gb_surface_reference_internal() checks srf->res.guest_memory_bo
for NULL and reads its vma_node offset and base.size outside the
cmdbuf_mutex scope that protects the backup pointer.

A concurrent backup switch, e.g. from SVGA_3D_CMD_BIND_GB_SURFACE
via vmw_resource_unreserve(), drops its reference to the old buffer
and installs a new one under cmdbuf_mutex. The unlocked check in
the surface reference ioctl can see a transient NULL. The reads
after the unlock can return another buffer's offset and size; a
further switch can drop that buffer's last reference and free it
while the ioctl reads from it.

Move the NULL check inside the mutex, and read buffer_map_handle
and buffer_size while still holding it.

Fixes: a97e21923b42 ("drm/vmwgfx: Hook up guest-backed surfaces")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260808233347.209DD1F000E9@smtp.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Reviewed-by: Zack Rusin <zack.rusin@broadcom.com>
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patch.msgid.link/20261007212051.2574235-3-qwe.aldo@gmail.com
[ sashal: Moved the unlocked NULL check, handle creation and buffer reads under cmdbuf_mutex, using this tree's res.backup and ->base.base field names instead of upstream's guest_memory_bo and ->tbo.base. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c b/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
index 20ab34d5ac766..0ef6121c3ac8f 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
@@ -1610,23 +1610,32 @@ vmw_gb_surface_reference_internal(struct drm_device *dev,
 
 	user_srf = container_of(base, struct vmw_user_surface, prime.base);
 	srf = &user_srf->srf;
+	metadata = &srf->metadata;
+
+	mutex_lock(&dev_priv->cmdbuf_mutex);
+
 	if (!srf->res.backup) {
+		mutex_unlock(&dev_priv->cmdbuf_mutex);
 		DRM_ERROR("Shared GB surface is missing a backup buffer.\n");
 		ret = -EINVAL;
 		goto out_bad_resource;
 	}
-	metadata = &srf->metadata;
 
-	mutex_lock(&dev_priv->cmdbuf_mutex); /* Protect res->backup */
 	ret = drm_gem_handle_create(file_priv, &srf->res.backup->base.base,
 				    &backup_handle);
-	mutex_unlock(&dev_priv->cmdbuf_mutex);
 	if (ret != 0) {
+		mutex_unlock(&dev_priv->cmdbuf_mutex);
 		drm_err(dev, "Wasn't able to create a backing handle for surface sid = %u.\n",
 			req->sid);
 		goto out_bad_resource;
 	}
 
+	rep->crep.buffer_map_handle =
+		drm_vma_node_offset_addr(&srf->res.backup->base.base.vma_node);
+	rep->crep.buffer_size = srf->res.backup->base.base.size;
+
+	mutex_unlock(&dev_priv->cmdbuf_mutex);
+
 	rep->creq.base.svga3d_flags = SVGA3D_FLAGS_LOWER_32(metadata->flags);
 	rep->creq.base.format = metadata->format;
 	rep->creq.base.mip_levels = metadata->mip_levels[0];
@@ -1639,9 +1648,6 @@ vmw_gb_surface_reference_internal(struct drm_device *dev,
 	rep->crep.handle = user_srf->prime.base.handle;
 	rep->crep.backup_size = srf->res.backup_size;
 	rep->crep.buffer_handle = backup_handle;
-	rep->crep.buffer_map_handle =
-		drm_vma_node_offset_addr(&srf->res.backup->base.base.vma_node);
-	rep->crep.buffer_size = srf->res.backup->base.base.size;
 
 	rep->creq.version = drm_vmw_gb_surface_v1;
 	rep->creq.svga3d_flags_upper_32_bits =
-- 
2.53.0


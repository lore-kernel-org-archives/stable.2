Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220938;
	b=VAH9A0VMO4t74fbRZlvGOanIJTI+bMn1ZoXNW1lYrUeUB5/oc9NJSdG2/LogZZLKHInp
	 wn8mIi8VFrD11S5bfq3aEYEuYlQdDgJVaIRwLvu9K+BTTAWQWIV1xfiuI+hQ8+e8sgglD
	 dF0bJslBLOigkBh9M43WWDbDq039xWyCIUmooo7P1WEHbNhlvFe6XoMlfgwTBN6CFunK0
	 eRXrqtgaV+4AFu8UYW6H21Rn6EeRGtrtzbk1X5MVegS11F4AfEztIGsh898Ss7SSYhTDD
	 oq8pj3kKTzRyyOF8KJ7FN5+44xn4d9PvUVin0Am77jcb1DhJex9K35dsN/ldidX3/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220938;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NzdZPh50IxVfCqPC4XjvCkVaGpn4f1RCBbOR8wJ5GEk=;
	b=SFccsS0TUSoZ1ZXU1GcTefoTP2qgpZoMFMM7d5Axgxm3qoyhfNL82WzanEFcq7YQ2mYr
	 DD8jBP2k5XEcC3dUDtdCY8AdZ3//8FYX8lI77rB3kldRHpREQAzWTh/8B1+tK4z9DY62X
	 8aP7ImZ279jM7bdMUmZpSIkGlBsgc3x9RDIm/3Ugl62a5vn6zzpyP9iL7bvxIaxsfETU2
	 faV+fTfkVt9+R7ww05ONTf5oQZ6InbwyLKxCRAPf4tzoIrIK0sOqn0hkggN3pNtoe5Or+
	 ZpI9SbcLwsSFHhy0kWKebnqixlr4cXQ+SHSZDF4PBx6HmlG4tH3plcLQ/7qd9Zky4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yAz3enPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A46C606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yAz3enPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CFE1F000C1;
	Wed,  2 Dec 2026 14:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220937;
	bh=NzdZPh50IxVfCqPC4XjvCkVaGpn4f1RCBbOR8wJ5GEk=;
	h=Subject:To:Cc:From:Date;
	b=yAz3enPE5U9OIMU9PI0c9U6RvO+MKtF7vwnmFWM/2fR1CuRhWnBq0qBXZEeoKciTE
	 mo11Yj0aAXLmH1JDIj8wQ98xeWouKId759yaaJLmLpwZEte5KsRQXsk43ej2rEsxSo
	 BBiJ/LLbTH6X2Ypw5OvJSIyq+YfWxmvzTVJb8a0w=
Subject: FAILED: patch "[PATCH] drm/vmwgfx: close TOCTOU on guest_memory_bo in surface" failed to apply to 6.1-stable tree
To: qwe.aldo@gmail.com,sashiko-bot@kernel.org,zack.rusin@broadcom.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:55:28 +0100
Message-ID: <2026120228-produce-outspoken-1b00@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 30131b82b062180183a09a97183a944fadab72ee
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120228-produce-outspoken-1b00@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 30131b82b062180183a09a97183a944fadab72ee Mon Sep 17 00:00:00 2001
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Date: Wed, 7 Oct 2026 18:20:49 -0300
Subject: [PATCH] drm/vmwgfx: close TOCTOU on guest_memory_bo in surface
 reference ioctl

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

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c b/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
index 164886a3e62f..3064a2a960e1 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_surface.c
@@ -1718,23 +1718,32 @@ vmw_gb_surface_reference_internal(struct drm_device *dev,
 
 	user_srf = container_of(base, struct vmw_user_surface, prime.base);
 	srf = &user_srf->srf;
+	metadata = &srf->metadata;
+
+	mutex_lock(&dev_priv->cmdbuf_mutex);
+
 	if (!srf->res.guest_memory_bo) {
+		mutex_unlock(&dev_priv->cmdbuf_mutex);
 		DRM_ERROR("Shared GB surface is missing a backup buffer.\n");
 		ret = -EINVAL;
 		goto out_bad_resource;
 	}
-	metadata = &srf->metadata;
 
-	mutex_lock(&dev_priv->cmdbuf_mutex); /* Protect res->backup */
 	ret = drm_gem_handle_create(file_priv, &srf->res.guest_memory_bo->tbo.base,
 				    &backup_handle);
-	mutex_unlock(&dev_priv->cmdbuf_mutex);
 	if (ret != 0) {
+		mutex_unlock(&dev_priv->cmdbuf_mutex);
 		drm_err(dev, "Wasn't able to create a backing handle for surface sid = %u.\n",
 			req->sid);
 		goto out_bad_resource;
 	}
 
+	rep->crep.buffer_map_handle =
+		drm_vma_node_offset_addr(&srf->res.guest_memory_bo->tbo.base.vma_node);
+	rep->crep.buffer_size = srf->res.guest_memory_bo->tbo.base.size;
+
+	mutex_unlock(&dev_priv->cmdbuf_mutex);
+
 	rep->creq.base.svga3d_flags = SVGA3D_FLAGS_LOWER_32(metadata->flags);
 	rep->creq.base.format = metadata->format;
 	rep->creq.base.mip_levels = metadata->mip_levels[0];
@@ -1747,9 +1756,6 @@ vmw_gb_surface_reference_internal(struct drm_device *dev,
 	rep->crep.handle = user_srf->prime.base.handle;
 	rep->crep.backup_size = srf->res.guest_memory_size;
 	rep->crep.buffer_handle = backup_handle;
-	rep->crep.buffer_map_handle =
-		drm_vma_node_offset_addr(&srf->res.guest_memory_bo->tbo.base.vma_node);
-	rep->crep.buffer_size = srf->res.guest_memory_bo->tbo.base.size;
 
 	rep->creq.version = drm_vmw_gb_surface_v1;
 	rep->creq.svga3d_flags_upper_32_bits =


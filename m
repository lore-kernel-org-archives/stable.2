Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220892;
	b=UUkwTSRW/dR+6bNxjdSjSxRLDj75rv3Bxo5DTWkrIffNea5qdk0VlFffKp8GEjQIOUkH
	 egMfCRVtLSsQ/yqxNMfcUy8G/zewtEzzQJohYHs6Y7TVRjBiCTAXxDsi4qSYlABmVuaaG
	 VYyOSoIjuDz+7EFu8xLwg63j07LcMxsb6UmGjN0s87KATvLWuI+HsMfVdT89+AS2Mdlwb
	 wjBchm674Zay6ytCU3BppEazvaSCRprLWsEtvPgWT5CRq3lmxABFqDxYGF9ZboX68RJCd
	 aOQYJpTIpngwHZzoHVeGZASPsyoiTjHt/piK8XtKQR53X+vp2nlp3u4dzqMC0uXbMfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220892;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BbJhpi+7EjjiYECI5j+b4ChwSGqJ9MIZymrlvkWWIsU=;
	b=IjZmqYg+Yl4lX1SDCswhm3A4wNMsb4MeGiI1ELLYG7cZxb+RkCtM6jtJbfKV1H9R5hKR
	 izlmmnYC9nuP/wJX/9q5OGHvEBnCvIi3iNV1bqlybMC4ycrIY+yYfebfZ2Z1NVkiSE8hJ
	 Lk8Ijd9PSx+EqCccp42NiFC58Kk4DQvpKD/wqeCsZo66SnPXWaiJzrHeG8y5TGGRvr+02
	 Q7TvXJlVlqaJGy40A7ZbAfvNdHbpVYvpB6zkdGCrDdgUtjMe4b94z0gN2An++Jd4N/I1F
	 t11JUF3bRTVmaFyM2YTpD0tDZtVrtgBYVKS/0JCl53ZqO0/gIBNYzv8ycuELRZ88JGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rA6+vQ0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF3D606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rA6+vQ0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4A41F00899;
	Wed,  2 Dec 2026 14:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220891;
	bh=BbJhpi+7EjjiYECI5j+b4ChwSGqJ9MIZymrlvkWWIsU=;
	h=Subject:To:Cc:From:Date;
	b=rA6+vQ0BBeENo3iHzNM9gsWzA48JLCla6bJQShDdSKCHV6vhMm6yU4RyzXL1WsW4V
	 Kqyn941ATeB7M0YIjMs2XZbGc8XKChnEE1HBMvbdqhzclOn6TKGk58bLzT5X6x+25s
	 hvtLq89J6sIIKMYeW7UpzPLpugHbezI9ZhdkJ1xk=
Subject: FAILED: patch "[PATCH] drm/vmwgfx: include legacy hotspots in GB-only cursor images" failed to apply to 6.1-stable tree
To: tomas@slax.org,maaz.mombasawala@broadcom.com,yunfeng.li.nb@gmail.com,zack.rusin@broadcom.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:51:29 +0100
Message-ID: <2026120229-irate-tapered-0f78@gregkh>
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
git cherry-pick -x c116d38c3ad3ccdc1153ee7713c0eafd62b1c235
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120229-irate-tapered-0f78@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c116d38c3ad3ccdc1153ee7713c0eafd62b1c235 Mon Sep 17 00:00:00 2001
From: Tomas M <tomas@slax.org>
Date: Tue, 27 Oct 2026 03:23:23 +0200
Subject: [PATCH] drm/vmwgfx: include legacy hotspots in GB-only cursor images

The guest-backed cursor path without cursor MOB support defines the image
using only the hotspot from the plane state. Its position calculation
also includes the legacy hotspot supplied through DRM_VMW_CURSOR_BYPASS.

Xorg's xf86-video-vmware driver supplies its hotspot through that ioctl
and loads the image with drmModeSetCursor(), which does not set a plane
hotspot. The mismatched image and position hotspots displace the visible
cursor by the legacy offset.

Use the combined hotspot for both the GB-only image command and cursor
position, matching the legacy and MOB image paths.

Fixes: eef295a85082 ("drm/vmwgfx: Restore Guest-Backed only cursor plane support")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Tomas M <tomas@slax.org>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Tested-by: fausten <yunfeng.li.nb@gmail.com>
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patch.msgid.link/20261027211729.646988-4-zack.rusin@broadcom.com

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c b/drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c
index 14490ead99cd..f0661e5effeb 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c
@@ -852,6 +852,10 @@ vmw_cursor_plane_atomic_update(struct drm_plane *plane,
 		return;
 	}
 
+	/* Include legacy Xorg cursor-bypass offsets in the image and position. */
+	hotspot_x = vps->cursor.legacy.hotspot_x + new_state->hotspot_x;
+	hotspot_y = vps->cursor.legacy.hotspot_y + new_state->hotspot_y;
+
 	switch (vps->cursor.update_type) {
 	case VMW_CURSOR_UPDATE_LEGACY:
 		vmw_cursor_plane_update_legacy(dev_priv, vps);
@@ -864,8 +868,7 @@ vmw_cursor_plane_atomic_update(struct drm_plane *plane,
 			vmw_send_define_cursor_cmd(dev_priv, vps->cursor.map.virtual,
 						   vps->base.crtc_w,
 						   vps->base.crtc_h,
-						   vps->base.hotspot_x,
-						   vps->base.hotspot_y);
+						   hotspot_x, hotspot_y);
 		break;
 	case VMW_CURSOR_UPDATE_NONE:
 		/* do nothing */
@@ -878,9 +881,6 @@ vmw_cursor_plane_atomic_update(struct drm_plane *plane,
 	cursor_x = new_state->crtc_x + du->set_gui_x;
 	cursor_y = new_state->crtc_y + du->set_gui_y;
 
-	hotspot_x = vps->cursor.legacy.hotspot_x + new_state->hotspot_x;
-	hotspot_y = vps->cursor.legacy.hotspot_y + new_state->hotspot_y;
-
 	vmw_cursor_update_position(dev_priv, true, cursor_x + hotspot_x,
 				   cursor_y + hotspot_y);
 }


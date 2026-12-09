Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790187;
	b=jKmqHz+dyW9pP+fxsJ1gazKVS9TNH58A/oiDVAVhFl/RPGy+GTispZHe2ZGxoq6NKlWf
	 e+pFb0CrZZqc5Iw4BjD8RMuMALnvpQX91vKYPe/YPDUju92cAS34L+WhvcZ7OmYGr0P0Z
	 9cfmG0jxHOhBGlFt7GOvrGvMiuQKQP4NbuszBw7RmxHSaxLF/CSgHu2LsXiWK55uVEoCq
	 BakmtC8PsTy735b6XDMs0bZtrQ+VgkMZEhVsnUH9SyxabRUhFkI7N/I+8sqkd5VgG6M8S
	 dkvHAxnGN9ndtkMQ53JazAFUS3hDJMPU89doex1E8WMjvUoHtdx3gEw5f/dXXTMfaug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790187;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yeRAE2XjA8I8T47Wxv0I/AmlZolXGRuDFBCz9wKseUc=;
	b=b6MXlBSSHcBA+gM+ozxNVPURRlP1WqwCficbo4pO80XvKB/FRsGmK6xWM4MW+DRAxEvq
	 63QMjfRYRwzf5G7csHSJw2zDstZgsns8j/OpAARuFbumyy7MgLgKUX+ICVb5q5x4H1VgA
	 tuAXznGx29OCnAhk3rz7uSoGCPho/JrArGPgAWMkojt/jcWzFf62+Iu6+khGrHMGz3kab
	 3+/+bi6x7aZwwUCqT5Sctiy+zRy5GVWCxUJyKCo6ytbBPBgT3Kf9ZNYXbGNW82r+IckZw
	 pHOK1EgMQq3AE+T1vr3La/FT0aoxLJ/58HfzWrESkd7amswkyuiSuHwAjSSLoJAlqpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k++K4BzS;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44373606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k++K4BzS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ye
	RAE2XjA8I8T47Wxv0I/AmlZolXGRuDFBCz9wKseUc=; b=k++K4BzSCQX0Y76rez
	IfcUciMUrKP68Pbm2jK3l/wui8fJzka7nFp+Bg372tTrfWiHZIH4om7vxAaS/dge
	AYLJBrwbg0axndSIf+EgVUtX3BEuV5cZX8bSslJAvPuoUj0NeUyzsVB4OrylPESW
	vOdTllMLijzhgWa3YmhNwXZ6A=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBH+gl_1xhrtuOFKA--.42206S2;
	Wed, 09 Dec 2026 12:22:23 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3] drm/omap: reject one-line planes on interlaced managers
Date: Wed,  9 Dec 2026 12:22:21 +0800
Message-ID: <20261209042221.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PSgvCgBH+gl_1xhrtuOFKA--.42206S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr13CryDuFy7Kw4fGFyDZFb_yoWrur15pF
	Wqyas8Wr1DGF4xJ397Z3WqvFWfuanakFWIgFy7Aw1I9a1YvrW3Ar1YqF9xuFy8GrW7Cw10
	qFsrAF9IqFy5AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zibdb5UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gH2NWsY14Gu7AAA3L

For an interlaced manager, dispc_ovl_setup_common() converts the
destination to field lines by halving it:

	if (ilace) {
		if (fieldmode)
			in_height /= 2;
		pos_y /= 2;
		out_height /= 2;
	}

omap_plane_atomic_check() accepts a destination height of one
(crtc_h == 1), which halves to zero, and the scaling code then divides by
out_height, e.g.

	decim_y = DIV_ROUND_UP(DIV_ROUND_UP(height, out_height), maxdownscale);

for a downscaled plane, and the FIR increment computation in
dispc_ovl_set_scaling_common() for an unscaled one.  A DRM master can
trigger this division by zero with a SETPLANE or atomic commit on an
interlaced mode.  The earlier
"out_height == 0 ? height : out_height" fallback runs before the
halving, so it does not help.

Clamping out_height back to one is not a fix: it leaves in_height at
zero for an unscaled plane, so the commit fails after the check has
passed, and it renders two frame lines for a scaled plane.

Reject a destination height below two for interlaced modes in
omap_plane_atomic_check(), so userspace gets -EINVAL at check time.
Since floor(y/2) + floor(h/2) <= floor((y + h)/2), the existing
crtc_y + crtc_h <= vdisplay check then also keeps the halved plane
inside the field window.

Also reject a sub-pixel source size (src_w or src_h below 1 << 16).  The
scanout info truncates those to zero with src_w >> 16, which leaves
in_height or in_width zero after the field halving and would trip the
WARN_ON_ONCE() guard added below.  drm_atomic_helper_check_plane_state()
accepts such sizes, e.g. src_h == 0x8000 with crtc_h == 2, because the
vertical scale is still 1/4.  This check applies to progressive modes as
well, where such planes previously failed later, in the commit path.

The WARN_ON_ONCE() is now only an internal invariant check and cannot be
reached from userspace.  Planes rejected here returned -EINVAL from
dispc_ovl_calc_scaling() at commit time before this change; the failure is
now reported from atomic_check, which is where DRM expects invalid
configurations to be caught.

Fixes: 80c397120fd2 ("OMAP: DSS2: DISPC")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-258107@kernel.org/
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Also reject sub-pixel source sizes.  src_w/src_h below 1 << 16 are
   truncated to zero in the scanout info and would make the new
   WARN_ON_ONCE() guard reachable from userspace, as pointed out by
   Sashiko.
v2: https://lore.kernel.org/all/20261209034517.18-1-shxzhaosr@163.com/
v1: https://lore.kernel.org/all/20261206031358.80-1-shxzhaosr@163.com/

 drivers/gpu/drm/omapdrm/dss/dispc.c  |  3 +++
 drivers/gpu/drm/omapdrm/omap_plane.c | 16 ++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/dss/dispc.c b/drivers/gpu/drm/omapdrm/dss/dispc.c
index 2a23b4c..29a1a03 100644
--- a/drivers/gpu/drm/omapdrm/dss/dispc.c
+++ b/drivers/gpu/drm/omapdrm/dss/dispc.c
@@ -2625,6 +2625,9 @@ static int dispc_ovl_setup_common(struct dispc_device *dispc,
 			pos_y /= 2;
 			out_height /= 2;
 
+			if (WARN_ON_ONCE(!in_height || !out_height))
+				return -EINVAL;
+
 			DSSDBG("adjusting for ilace: height %d, pos_y %d, out_height %d\n",
 				in_height, pos_y, out_height);
 		}
diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapdrm/omap_plane.c
index e3f6004..7852676 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.c
+++ b/drivers/gpu/drm/omapdrm/omap_plane.c
@@ -267,6 +267,22 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
 	if (new_plane_state->crtc_y + new_plane_state->crtc_h > crtc_state->adjusted_mode.vdisplay)
 		return -EINVAL;
 
+	/*
+	 * An interlaced manager splits the destination into two fields, so a
+	 * one-line plane would leave an empty field and divide by zero later.
+	 */
+	if ((crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE) &&
+	    new_plane_state->crtc_h < 2)
+		return -EINVAL;
+
+	/*
+	 * A sub-pixel source size truncates to zero in the scanout info
+	 * (src_w >> 16), which the scaler setup cannot handle.
+	 */
+	if (new_plane_state->src_w < (1 << 16) ||
+	    new_plane_state->src_h < (1 << 16))
+		return -EINVAL;
+
 	/* Make sure dimensions are within bounds. */
 	if (new_plane_state->src_h > max_height || new_plane_state->crtc_h > height)
 		return -EINVAL;
-- 
2.53.0


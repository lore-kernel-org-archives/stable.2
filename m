Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526874;
	b=Ro8g4dOD5rie2ZuT29dhHdUxTHgQpz3Jg8EMzF7+h+Q22tSfLdBzLWT8/GupZUz6axDY
	 X0ODzI3kJg31tYqyRUzXH3NSdHMqLIQCsFI9uIekeThfY+2sLd++almdiqPu1lK9mkkOT
	 zW90Gk2XDqyEI7Iz/z1u8s6hLUvpxGq5DEhmmQf03OoiXOTIcNbkpsXYeukXZkCwhWz2p
	 9h+qhGg1eD5Z/lb5nU/u2a0Ec/D2gt81HesHVzylywM3GjQfF+HfoR3WYAn8SdyfGLBAi
	 VKG86eOrkYgvxup/+tU+IrjVIY3GiY44q1bEOXP4QvBw9s+l+1oL+Ev8fSIisevY+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526874;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WG8qnVVOow7SKiNDVYNJi5keCV2c0jLTXBrE2BNz674=;
	b=tjY6c+lRvaroR4ibFhi3KAwDwQzQCiBy1ibDSUJIBMuhm3NyI4zt+L9CIs2/dUqRoa03
	 8lz/sFSO96q7tQcD3NHEiV51x0+p+FefDZt88ON47P8btf7sGfGss/z909pkDc9pgWVkr
	 M+gyxdWp7vqfNaWSQgZkxaC8s4+08KovZQf8UGRByqr6AxTfSswsS0ACXExW8kscOK08C
	 DGj3U1pomn79rXGCkXVhL71rxKkdCp9ZQKbZ6wNhMzSzHdvngyTHie1Vc4igflyJqRJc8
	 75kebVbYb6xqi8ZkTT0uxIMAdrBAzcsybiKGvX/HPgioWLAhonHICljsmhgZE7el3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g99DCOmM;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346FD606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 03:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346FD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g99DCOmM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=WG
	8qnVVOow7SKiNDVYNJi5keCV2c0jLTXBrE2BNz674=; b=g99DCOmMj1cipsaJOS
	OC6tbDIu0ZQck5tpS7b+j5ufZNgR/bpV3+/uh9i7o8apEjTjjOmHqbxCYcuwcLJl
	RSSVNnKpshl8sMw+HiMEIPKz+42JZ5Wp6M1O+MrLnY3RtLNiicddYjP688VA1dyC
	YSwtTIiglYofKjXCTnEYESFIo=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v8Do0hRr2GrSMA--.31851S2;
	Sun, 06 Dec 2026 11:13:45 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/malidp: reject zero-sized source rectangle
Date: Sun,  6 Dec 2026 11:13:43 +0800
Message-ID: <20261206031343.60-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3v8Do0hRr2GrSMA--.31851S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJry3tr47Cr4fCw18Kw4xCrg_yoW8Ww45pa
	17CrykZry8u3WDK3s7Aa1qqFW5uaySgFW3KFy5Jw1Sqw45Kry7twnaka43W3y3JrZrCw1a
	yF1DArn8XrZ0yF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pitkZ_UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QnODWsU0unlRQAA3D

malidp_crtc_atomic_check() converts the source size to U32.32 and divides
the destination size by it:

	h_upscale_factor = div_u64((u64)pstate->crtc_w << 32, pstate->src_w);
	v_upscale_factor = div_u64((u64)pstate->crtc_h << 32, pstate->src_h);

src_w/src_h come straight from the userspace atomic plane state.
malidp_de_plane_check() validates crtc_w/crtc_h but not src_w/src_h, and
drm_atomic_plane_check() only bounds the source rectangle from above, so a
DRM atomic commit with SRC_W or SRC_H set to 0 reaches this division and
raises a divide error.

Reject a zero source size in malidp_de_plane_check().

Fixes: ad49f8602fe8 ("drm/arm: Add support for Mali Display Processors")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/arm/malidp_planes.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d1..8673fa5 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -542,6 +542,14 @@ static int malidp_de_plane_check(struct drm_plane *plane,
 	    (new_plane_state->crtc_h < mp->hwdev->min_line_size))
 		return -EINVAL;
 
+	/*
+	 * malidp_crtc_atomic_check() divides crtc_w/crtc_h by src_w/src_h, so a
+	 * zero source rectangle would be a divide by zero.  The core only bounds
+	 * src_w/src_h from above.
+	 */
+	if (!new_plane_state->src_w || !new_plane_state->src_h)
+		return -EINVAL;
+
 	/*
 	 * DP550/650 video layers can accept 3 plane formats only if
 	 * fb->pitches[1] == fb->pitches[2] since they don't have a
-- 
2.53.0


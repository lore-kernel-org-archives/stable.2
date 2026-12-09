Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783352;
	b=NX7LWWuTaRUT+g72Ic6x/rhZQaPXoWsx2L62/s5q88HmP36jONxhSW4xs4O5k64XV/xa
	 J6nnyJ2llmwLRQxleqW1YVqYFfuOa3e+yT1jIUSBmEmqEoDqtnsG7LuaeYsVmh2Rb/kbo
	 OTTG29ZCbQtW1MBVgwIA0l4spjF6tOS3qg/vwmrSc+pb+mXYcVmTOEngLS1Gy+U/ScnLr
	 23nBliZVxTNZD/3GzgoEbShgaLwJuics+0p/umvcCqimd2eyOb31FAkWukzeWYuNskAOZ
	 9k3QWBGcmJcKBzGruYCcns9ACeOpuTVMNedUuet/xfKGcrCU3CEaMVRueoLFP+1C+VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783352;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AxkjRvBHsVDupqmvoP+QoXzOz6sJb50fDHR0E7Ea+a8=;
	b=WdNgLmTP0fSVKWgWAJVd1fz1hcoc0bFSHo9B8zZKANohRI+nVLsnUQ1VUIxBG8QIGL3w
	 BHpsZb6fA+3TGoG4GEopZ6pSWTUp9oi6TtbpvJXqSd8QloYQI2V0S04HRSKkghHm27SVa
	 tpXXt255EcrUozBCvVLLW1th80EjRYa9/HcAzjr2vr4+tBznmb1KH3IaJjNSU42P1qfYm
	 DyWEghAFr9Er3X6XIvUoWh4Ej/4O5mSD7FcoWxekEBw4gSPgv+HKC6aoTTL9l3d5DJ5lM
	 Y0vJ2IkyRkn1U2LY0eXjGw0lEDu0aS5lQv9yMb1e3tpKsfh1z+oG1cndY1bH2t4tCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fb8xCd7o;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20028606A333
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20028606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fb8xCd7o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ax
	kjRvBHsVDupqmvoP+QoXzOz6sJb50fDHR0E7Ea+a8=; b=fb8xCd7o96ksOZ8Q2a
	0GzWHbSBCbhef3HZrYCWhl3ggDV5WdgyfLtXdQPI+5Sb31XP4V1FFcKQ654EcOST
	9wjnypqwfo7fUnNMe8t2tnzILJlDD+6+yo3sXjzCVo+GWKFF3OxGolDFP9m0Igvg
	IDs8jUbOWjqxcPULSCs2nJR6k=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_3fbvBhrWzSINg--.63574S2;
	Wed, 09 Dec 2026 10:28:44 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/nouveau: reject zero/one-sized overlay destinations
Date: Wed,  9 Dec 2026 10:28:41 +0800
Message-ID: <20261209022841.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3_3fbvBhrWzSINg--.63574S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF13uF18ur4rAF45Xw4rGrg_yoW8KF17pa
	13G34a9w45Jr1Igw48Can0yF45uanYgF4UK345Cw1rtryFyF1YvrWS9w1a9r45Jry7Ww1f
	JFs7trnxZr1jka7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRFeHxUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hxHhWsYvNwWZwAA3S

The pre-nv50 overlay planes compute

	nv10: NV_PVIDEO_DS_DX = (src_w << 20) / crtc_w;
	nv04: NV_PVIDEO_STEP_SIZE = ((src_w - 1) << 11) / (crtc_w - 1);

crtc_w/crtc_h come from the legacy SETPLANE ioctl.  __setplane_check()
only bounds crtc_w/crtc_h from above, and verify_scaling() compares with a
strict '<', so crtc_w == 0 (nv10: 0/0) and crtc_w == 1 (nv04: x/0) reach
the divisions.

Reject a zero destination size in verify_scaling() and a destination
smaller than 2 pixels in nv04_update_plane().

The nv10 division was introduced by 515de6b27f96, while the nv04/nv05
path, which divides by (crtc_w - 1), was added separately by
ab9b18a6a13c.

Fixes: 515de6b27f96 ("drm/nv10/kms: add plane support for nv10-nv40")
Fixes: ab9b18a6a13c ("drm/nv04/plane: add support for nv04/nv05 video overlay")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Add a second Fixes: tag for the nv04/nv05 path (ab9b18a6a13c) and
   mention in the changelog which hunk comes from which commit, as
   noted by Sashiko.
v1: https://lore.kernel.org/all/20261206042755.38-1-shxzhaosr@163.com/

 drivers/gpu/drm/nouveau/dispnv04/overlay.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv04/overlay.c b/drivers/gpu/drm/nouveau/dispnv04/overlay.c
index 214d511..6261fa0 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/overlay.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/overlay.c
@@ -94,6 +94,11 @@ verify_scaling(const struct drm_framebuffer *fb, uint8_t shift,
                uint32_t src_x, uint32_t src_y, uint32_t src_w, uint32_t src_h,
                uint32_t crtc_w, uint32_t crtc_h)
 {
+	if (!crtc_w || !crtc_h) {
+		DRM_DEBUG_KMS("Zero-sized destination: %dx%d\n", crtc_w, crtc_h);
+		return -EINVAL;
+	}
+
 	if (crtc_w < (src_w >> shift) || crtc_h < (src_h >> shift)) {
 		DRM_DEBUG_KMS("Unsuitable framebuffer scaling: %dx%d -> %dx%d\n",
 			      src_w, src_h, crtc_w, crtc_h);
@@ -383,6 +388,12 @@ nv04_update_plane(struct drm_plane *plane, struct drm_crtc *crtc,
 	src_w >>= 16;
 	src_h >>= 16;
 
+	if (crtc_w < 2 || crtc_h < 2) {
+		DRM_DEBUG_KMS("Destination too small for scaling: %dx%d\n",
+			      crtc_w, crtc_h);
+		return -EINVAL;
+	}
+
 	ret = verify_scaling(fb, 0, src_x, src_y, src_w, src_h, crtc_w, crtc_h);
 	if (ret)
 		return ret;
-- 
2.53.0


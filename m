Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531302;
	b=Iw2Pffz+L9Tm23t5jLAxhUTmPUFWyT+8arqu2X0PvkTNPfHB+9NuoOOQ/FhKLZrwit03
	 K+VI7zQ/4le1hK3S2ykhqshvvI6q8qxY7SZKYr2P/A/RXOrmEfkx2SotLmJbSvQJiNBTr
	 AeSiSdWA0RgvUEtnQ1Ar9qPmsh4N39CMAnwhLhF9W56ng4a2HthX4KMvin+pYhzfeq/4g
	 C9/JLbbmS3e6LX8cMoXdbwPps3KAoSLRuVleTpfjGbrPUS9tUrQ8XkhBzvUfY2e06bsoN
	 LYhFZudAZktkjeV5UVNpA5y2BHZ79whE3SSiqvdTz721+3hxHB4Vb9/zT4ozy++acww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531302;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ANXw4iq0N8WtZeS516phdpRQONSAD5XXnsOoiBITheY=;
	b=Kh7hwM9tnh2K4Wxs09OlX9k23xFYZFEH59OO0Ly8rwYJQAStC1rbMhzZJMJPdBFPzJPB
	 aWgY/WD8PA5A9gD5bNUlMWxQ0m3WRrR2e6YHORQJkC4QSPaWUk1Wk2oxrIZ7VwVpQ8mQy
	 lMkflmpMGMgi9G3zXXQrWfP92MNEx6y3STj9r0K2vi5w8+/+PRuy+2Nrify9t5s+BlLjs
	 VOTpgCPdG0N70bS/2RR7uWnveyuvM5fg4yXQ2mQom6rNt6eyjDqpFsS9h9USK5/qIbzjl
	 paAZ+xJ6lXkGXZ1ApYudCtuNEVY/tA9tyzpHzKyUM/2htAlN/kecdZ1AA2FdUbFL7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Sts/DPvM";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945DB606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 04:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sts/DPvM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=AN
	Xw4iq0N8WtZeS516phdpRQONSAD5XXnsOoiBITheY=; b=Sts/DPvMvbE8YVkN/u
	StK6mIEzzRKmi8PLhDru/mT6pnjRBW+eClcEut7MY4EuO7E769xDKbxY1eK6Q8TU
	Y2Nks2lqENstDOewNid9lf7yxAZPclrzIwAG3jkjHRIqJJIrluVADO6r7cs9ogd7
	fd05qKjgazUD+yeLnUC5+tUpw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnT9hM5BRrBZe6Ng--.39036S2;
	Sun, 06 Dec 2026 12:27:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/nouveau: reject zero/one-sized overlay destinations
Date: Sun,  6 Dec 2026 12:27:55 +0800
Message-ID: <20261206042755.38-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDnT9hM5BRrBZe6Ng--.39036S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF13uF18ur4rAF45Xw4rGrg_yoW8CF47pa
	1fGa4a9w45Jr4I9w48AF4YyFW5uanYgF4agry5Cw1Sq34FyF1Yvr4I9w1a9r43Jry7Ww1f
	JFs7tr9xZr1xCa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piQeO7UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7Q0samsU5E1+lQAA3b

The pre-nv50 overlay planes compute

	nv10: NV_PVIDEO_DS_DX = (src_w << 20) / crtc_w;
	nv04: NV_PVIDEO_STEP_SIZE = ((src_w - 1) << 11) / (crtc_w - 1);

crtc_w/crtc_h come from the legacy SETPLANE ioctl.  __setplane_check()
only bounds crtc_w/crtc_h from above, and verify_scaling() compares with a
strict '<', so crtc_w == 0 (nv10: 0/0) and crtc_w == 1 (nv04: x/0) reach
the divisions.

Reject a zero destination size in verify_scaling() and a destination
smaller than 2 pixels in nv04_update_plane().

Fixes: 515de6b27f96 ("drm/nv10/kms: add plane support for nv10-nv40")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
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


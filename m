Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438565;
	b=FgVHVJJCeVGvDV6TZZ3865IKboHh5wGartJIdW6nQ1XKFNRk+2JOSVuKj8irSbAweIvt
	 hjdpe+rAHaYqSJgT1T6Wnr0+BuoeZcWcRPg/Xn4jhPi/u2PlvCF4rOk3ltGuuFZRhdPjY
	 hujmt7kBSLzaygDqCviCEYV6H95GeRqptLAs7sdJIx2A+EyobMVAwBzHle7IPwn+/wMIX
	 X63+tVIhDA/7xcQlK1s48nz3xB/w0nodlfF/SACB1c1ZkBLhW8zVnIiyNcqbNxlcptu7F
	 zbMyW3VYl4W89RSMH3GGsFhTENmW7bMGw8qbd1HM78GWfeInUSA5vQ7oko8MwNgLftA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438565;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=A1caN+klDcksJj5LmgLHI0O2pCNZFdxMkdtbhZuaLvo=;
	b=4f/DNIZZPgYCH2qmxX5K+MluMobFcFTCRxzeII9MHLrBiKKrT1Lq3pVWeWJZIXqIvaM7
	 IeDT/dcLWkHyVCJLsEJYf1Vwvf9vIYPSBPQsm7i2cs7HsGFFIXIGkyjcwhJiTJlEjG4Y6
	 FdXY7Bw59c6KqI7lVLLKKWEtar+sjUjQyU3r7oGPhgrh4Jmra9DC7AuH91/f4OFZ7nqEp
	 bEP22BY+waGuUvrKJOkbXWwo8gKauad/MobJB94kFiQRvx8J05U7GjANl/XdLTy3QRBDO
	 1k3Hs/ILmwGp+3s1VzRmVCeo6+1XlDDKGCSlYdmDKVq/Wv2l4MgaShYc3dxJkpO3A0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="U/Roslkk";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF918606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 02:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF918606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U/Roslkk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=A1
	caN+klDcksJj5LmgLHI0O2pCNZFdxMkdtbhZuaLvo=; b=U/RoslkkbY+JPidYDy
	mV3XPri+YsjkenwkoS/H7lBIr7do7QTyE7Qsbv80iTR3xE88vTqXp3B0UkRsVBxV
	EFM6QpHgPUUTzCLMqEMgDew9l0tl8YTiX0tR/KWemDb+Pupfb+m1a54OyNlJeDmD
	6rzqVEZkq2kDYpUdjYygdF5NU=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3P4DUeRNrQeGuMg--.25495S2;
	Sat, 05 Dec 2026 10:41:25 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/meson: disable OSD1 for invisible planes in atomic_update
Date: Sat,  5 Dec 2026 10:41:23 +0800
Message-ID: <20261205024123.19-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205021754.64-1-shxzhaosr@163.com>
References: <20261205021754.64-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3P4DUeRNrQeGuMg--.25495S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyUXrW3ZFW8tw1xtr1UKFg_yoW8tF1UpF
	W7Ga15Kr4kZF1Ut3srAw4fAay3uan3Kay7KrWkKw1F9r1agF47ZayfK3yfWr4UJrWrG3WS
	yFsakFWDCr4xArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pNYLyNUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RUzcWsTedWUDwAA31

meson_plane_atomic_update() computes the scaler phase steps as

	hf_phase_step = ((src_w << 18) / dst_w) << 6;
	vf_phase_step = (src_h << 20) / dst_h;

using the plane destination size.  When a plane becomes invisible (for
example a zero destination size submitted through the atomic ioctl),
drm_atomic_helper_commit_planes() does not call ->atomic_disable() for a
plane that keeps its CRTC; it calls ->atomic_update() instead, so dst_w or
dst_h can be 0 and the divisions raise a divide error.

Handling only the division is not enough: returning early would leave OSD1
enabled and still scanning out the previous buffer's DMA address, so a
commit that replaced the framebuffer and freed the old GEM buffer would
become a DMA use-after-free.  Call meson_plane_atomic_disable(), which
clears priv->viu.osd1_enabled and disables OSD1, and return.

Fixes: 7db647aa8b13 ("drm/meson: Add primary plane scaling")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b8..f836c8f 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -131,6 +131,9 @@ static u32 meson_g12a_afbcd_line_stride(struct meson_drm *priv)
 	return ((line_stride + 1) >> 1) << 1;
 }
 
+static void meson_plane_atomic_disable(struct drm_plane *plane,
+				       struct drm_atomic_commit *state);
+
 static void meson_plane_atomic_update(struct drm_plane *plane,
 				      struct drm_atomic_commit *state)
 {
@@ -152,6 +155,17 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	int vf_bank_len;
 	u8 canvas_id_osd1;
 
+	/*
+	 * A zero destination size makes the plane invisible and
+	 * drm_atomic_helper_commit_planes() still calls ->atomic_update() for a
+	 * plane that keeps its CRTC.  Disable OSD1 instead of dividing by a zero
+	 * dst_w/dst_h below, and to avoid leaving it scanning out a stale buffer.
+	 */
+	if (!new_state->visible) {
+		meson_plane_atomic_disable(plane, state);
+		return;
+	}
+
 	/*
 	 * Update Coordinates
 	 * Update Formats
-- 
2.53.0


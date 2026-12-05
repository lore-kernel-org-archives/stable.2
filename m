Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437124;
	b=Q8XuZlISNpWdS5DqlKt8fD0DzCHW+fBVxZl2WUFQNtIt4WU8Za2oZeZj5neIuL4XW6GP
	 TkAUDlQkYOhkButqQ2TD1vT7UuRcbfUq75zwn+5Dd9b6GoOtGrMiaqE+IY8mZRZ2uwWQ5
	 zhGk+EHBuHHUbmLPfPuovsI6e+t3EgtY9p0wrL+tiJfvrxRv1iM1dYf+Fq8IcVJIyPhRs
	 9fZEkj1lvrd+oqVGZimdPxBS3I2t9ckAzIIQwRkCbk4Matuogrd5fLmvR5klwQwlmd7BD
	 L10sjJkqTj+2dwIcvuG6kiirRaMkNV95yRqq0RpPN4Q25CiwpFeOkdAhaXII+hO9AkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437124;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+OA6Ip4EwTISE1SDyyTN/hOWEgLsmTySAZT+yeMDTL8=;
	b=jMYX/9rPbcY2+IlQ/w022XqqZZ6/sLpA9At9YgWrHrTWNswmp75EOBUWJyaw3/U5w+ym
	 9cpk0gPZ9fIKPijBNuYWHaa481vRFpUMDKwxdQWnhJOqvaFpU1ubMIPuMGPEbNAA6zc/4
	 9t91IQSB+6IQInYrAmwyXHndD6j9sVIg0LlACnp0MCs2PlaoDTP5vF6b9tFTkiCy+DlCm
	 8Ia7GrHKOILnkCiKSp1gBJOM6HLlSmTtoYRI5uTzoWPMdaHOypJWv9cxpl0sxEA3HHGvu
	 aDkNKt0KvxMR7hw2adr6Uh/B8fkfMRCTtlOjpPxMaYJ+WHRl0cB1Rlj+A/H1HiDGXGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bF5HBpR7;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD34606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 02:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bF5HBpR7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+O
	A6Ip4EwTISE1SDyyTN/hOWEgLsmTySAZT+yeMDTL8=; b=bF5HBpR7lNhWlN1Rli
	5vCv1q76lciC4vGWFquiRPxd7SFl7MyY2oHI9E5ed9UrSGGxj09eaDojOOLYnLyQ
	YlD+fsFY2ONz4svT3XDj8HKRCyXb9MnWa5vHkyURBO11e91BmcHmwImhGMmAI+L1
	Zqo6jzCsOc5s5YWFoyBPHjWSw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBHbXlSdBNrlZzCIw--.43013S2;
	Sat, 05 Dec 2026 10:17:55 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/meson: skip invisible planes in atomic_update
Date: Sat,  5 Dec 2026 10:17:54 +0800
Message-ID: <20261205021754.64-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PCgvCgBHbXlSdBNrlZzCIw--.43013S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyUZF4kXF1Uuw4kJr13urg_yoW8XF1xpr
	4DAay2vrsYvF1Dt3srZa1xAayfWa1fWay2grWDtwsYvrnxKF47ArW3K3yfWrWUJrW8C3WS
	vF9akryDCr4xAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pM5l1UUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RTREGsTdFStngAA3T

meson_plane_atomic_update() computes the scaler phase steps as

	hf_phase_step = ((src_w << 18) / dst_w) << 6;
	vf_phase_step = (src_h << 20) / dst_h;

without checking new_state->visible.  When userspace submits a zero
destination size through the atomic ioctl,
drm_atomic_helper_check_plane_state() marks the plane invisible but
drm_atomic_helper_commit_planes() still calls ->atomic_update() for a
plane that keeps its CRTC, so dst_w/dst_h can be 0 and the divisions
above raise a divide error.

Return early for an invisible plane.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b8..5eeee77 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -152,6 +152,15 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	int vf_bank_len;
 	u8 canvas_id_osd1;
 
+	/*
+	 * A zero destination size makes the plane invisible, but
+	 * drm_atomic_helper_commit_planes() still calls ->atomic_update() for
+	 * planes that keep their CRTC.  The scaler factor computation below
+	 * divides by dst_w/dst_h, so bail out for an invisible plane.
+	 */
+	if (!new_state->visible)
+		return;
+
 	/*
 	 * Update Coordinates
 	 * Update Formats
-- 
2.53.0


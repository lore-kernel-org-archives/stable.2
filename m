Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535067;
	b=xujoEnqZLB9LYhOxK/pt0CwbEKQkWZTxpTu90zT4YKbaONCAEDUgySJS0idhTzyufdqA
	 FB7NHhyvWHfyHlH1yuPZSsnPD5CsmwYojH5XTbYWf4yadGU2Dtw5hZbJHcM4/gJX8nXIb
	 0q5Dm2zU9TBBf3U6MGD2AFtFytZbvbamRjak5FnHNOQSu2obUV2fDbAp8Gkb/V5veQ16O
	 4tIokP+FW8VzHCZhUhysadQ2hLtG5XCAwsnMYsJZY6jAtGcPK6TCon/Qt8FHeY/4q2qyW
	 xqMLSrNvFw4yM9un9caj7pwvRV4iFd7f6t9KZ4yBA1X3UKdXnUIJJbn2rBBi8GE+WgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535067;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=npEuSUMSrjzh89PJ1whczHZIDV3XXTzt5/fAdFM7Pt4=;
	b=Yd6+emNTK9Z2gmoTgne/yEjrCuiTbdhqpSxbQGAC0Hrryo3cCJgIZMnknWa3IO3nyg8m
	 +jeGEr2ubcJnd1LxpqZuJybYbIWfMuXVD2/QPZmX/OLvZ05l2Qli7Ta+nLYRaUo+OQrER
	 /RQuZFU+kB3vw8mIeY00d8J1r+kyhV4BcTg09ebYnpClLmpMr39TMQQK6EmsbTq6gqY5/
	 75/QY/D1vLxYgX4KlIqozUowr4ZJNHdVMY0Ua9dscGKT46iQ+ji8HWkYHn/KESVBrX5yW
	 Hy5cdtuSIXnzy60QkymrZ/b3MEN0m8XmGa3ZuCEMsAmGQeaf2SMq6uNDeXUOnLjbS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="QOTjVMQ/";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6478A606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 05:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6478A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QOTjVMQ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=np
	EuSUMSrjzh89PJ1whczHZIDV3XXTzt5/fAdFM7Pt4=; b=QOTjVMQ/uGz7VD7qXk
	OGwfjG1dqaP17ggWo9rfrCK1yRIasmg3sUOuZGWbYtoEZF8bAGsFi5HLMK+MABoY
	NeLuQ0TAEwMfmW+hDYK6/YwnqqKp8IQAytJL/t+NW2EfIhr3qreYoHr+V43BGE/h
	cQKdzjzjgBJ+woluX9h3Y3IHg=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3nx7w8hRritHTMg--.61012S2;
	Sun, 06 Dec 2026 13:30:25 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v3] drm/sun4i: reject zero-sized layer
Date: Sun,  6 Dec 2026 13:30:23 +0800
Message-ID: <20261206053023.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205023430.19-1-shxzhaosr@163.com>
References: <20261205023430.19-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3nx7w8hRritHTMg--.61012S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1UKw48CrW5Ww4xJrW3GFg_yoW8Ar4kpr
	Z3CFyF9F1kJF1Ygrs7Aa4jqrn8Ga18Wrn7G34DAFs3Jrn8tFyFgryUKa43Kry5GrZ3Jw47
	tw1UCr98KasIkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi7GYPUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hHYF2sU8vFo8gAA3W

sun4i_frontend_update_coord(), reached through the frontend path, computes
the scaler factors as

	(luma_width << 16) / state->crtc_w
	(luma_height << 16) / state->crtc_h

state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
DRM core only bounds them from above, and nothing in the sun4i backend
rejects zero, so a commit with a zero destination size divides by zero.

Reject zero-sized layers in sun4i_backend_plane_is_supported().

Fixes: 96180dde23b7 ("drm/sun4i: backend: Add a custom atomic_check for the frontend")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Point the Fixes tag at 96180dde23b7, which wired the frontend into the
   atomic check path and made sun4i_frontend_update_coord() reachable from
   an atomic commit, instead of dd0421f47505, which only added the
   frontend driver.  Suggested by Sashiko.

 drivers/gpu/drm/sun4i/sun4i_backend.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/sun4i/sun4i_backend.c b/drivers/gpu/drm/sun4i/sun4i_backend.c
index f01ab79..0b6505d 100644
--- a/drivers/gpu/drm/sun4i/sun4i_backend.c
+++ b/drivers/gpu/drm/sun4i/sun4i_backend.c
@@ -442,6 +442,13 @@ static bool sun4i_backend_plane_uses_frontend(struct drm_plane_state *state)
 static bool sun4i_backend_plane_is_supported(struct drm_plane_state *state,
 					     bool *uses_frontend)
 {
+	/*
+	 * sun4i_frontend_update_coord() divides by crtc_w/crtc_h, and the DRM
+	 * core does not reject a zero destination size.
+	 */
+	if (!state->crtc_w || !state->crtc_h)
+		return false;
+
 	if (sun4i_backend_plane_uses_frontend(state)) {
 		*uses_frontend = true;
 		return true;
-- 
2.53.0


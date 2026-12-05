Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437094;
	b=l6K02tVNkl2NnRGxJfs5i2sWztjyQ8Pk1zPeHXtbphrsUijwEaNa6DU7Ppz6inxgaGHN
	 RCdOoXyrT1Z5e0Epuh041GTxHG+tARnhwL1csPzlbUL/C0dpE+RvkF6TgYml+CVcd0cu2
	 QYhJuwZzzmMZ+hO52B6ejfiRjTeCM7yalZykeHuseOBsocwnatdVX95QGQ1LaK+fdrEcJ
	 lGxL7+iRLMrLIdxx+QN1gqYtSfmN6Da9ZegBTFxjaEs/dq3aDiKtj9pY6HLFUMSv4aKpu
	 DxfCDYX75EtHI+3H1gclFGi4bo4PTIHkjC7GM0XPvtHRMm659ldFyZAa7bOJjJJGcdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437094;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1LLFg+P4HcTmjtd2Kh3wXR0nQ5lvcATR6L3ZUcuPsJs=;
	b=N61bZpphV8iZ6MkIEE/iEyRPTtay3QnpSm8fzkwPOlQik1Pkt19j4Vi5oKhmR+xjmaRo
	 VPdLJ0B1gtM6EQWaBYbIeqAgMGqu1e9VvBjjOOH9R6BnpXDlZ18N5+ouE5UUxQJk8ox22
	 r6KEEYEs/BUBOviELIEC736h9kk20H9H7A64NvoSrjQOZ3dmtPqpy+KiVHQmwnwWcv62u
	 n3v4v3HBKG3NL+iVBXK9Ah0sELOlRdlPSvMUVF9H/TVgKhVxnAs9nd8gjgDE4hoBjJxpB
	 lyhb8njXpjqaCLEolEnB7wxQ7NxsUIrMDYC3ltv6TAo0Xg2SJFG+0wW6OpWxESjyISQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XI0GlVAH;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414AF606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 02:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 414AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XI0GlVAH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1L
	LFg+P4HcTmjtd2Kh3wXR0nQ5lvcATR6L3ZUcuPsJs=; b=XI0GlVAHMA+w8TrjkP
	JkLIuN0Fus5GAFrGtmXpb5miCV5mwXZ+fyQNjoR31U0wca2W+7T37bPaVF5c1BDI
	S0zqQQI8JZOtC3hGmtES5NYjEoG1dj/wM2Aczj08scTULgIkJhCE6xArIlcFlkDL
	ArUzrBYI7YB7v+uzYCWmVBgQA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3X0ZFdBNrpSQsNQ--.37237S2;
	Sat, 05 Dec 2026 10:17:42 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/sun4i: reject zero-sized layer
Date: Sat,  5 Dec 2026 10:17:41 +0800
Message-ID: <20261205021741.44-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3X0ZFdBNrpSQsNQ--.37237S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1UKw48CrW5Ww47tFy7ZFb_yoW8Gw1kpr
	Z3CFyFkry8JF1Ygrs7Aa4jqrn8Wa18Wrn7Ka4DAan3J3Z8tFyS9ryUKa43KrW5GrWfJw48
	tw1UCrZ0qas8CaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piEoGDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gbNDGsTdEa7tAAA3s

sun4i_frontend_update_coord(), reached through the frontend path, computes
the scaler factors as

	(luma_width << 16) / state->crtc_w
	(luma_height << 16) / state->crtc_h

state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
DRM core only bounds them from above, and nothing in the sun4i backend
rejects zero, so a commit with a zero destination size divides by zero.

Reject zero-sized layers in sun4i_backend_plane_is_supported().

Fixes: 9026e0d122ac ("drm: Add Allwinner A10 Display Engine support")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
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


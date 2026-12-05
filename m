Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438107;
	b=3DT3qbzg+EPPDyVNY3S8yPome4aznLF2zBH5hlJ4RSP4qSlupzV6llO7XBJJpTL4kjfA
	 DSfaCE7Djiq6e/XoH6dKYnXEHNVpyqbiHAFeQZlSFZGbLw9NZE5/1jiXnuy/w5tCFFlAh
	 jSx33njHozrlnd0c1Q2gjcC74/rMhSDs0PJsO8Ok7qZfmQIr17/QXzAkwLkeVQ2fJU8ho
	 2rBpj3ZqsjqDrzDDKnkM34dnyATL8veA1aX/ri87QrG3QdTQdQWu7Dc4PTpI2G3kZ3cxb
	 U7d/HrQWR08tTl41gW4F0w1QBpR4Og7dhOS6mY6rchbCKf8spcfYmdiFFJHckfG85fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438107;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eP/NqupUV4+kBQTgpcKIMo9z+GkPtF5Eb5psTLdWmak=;
	b=lYhLX6El8tvdU7YPm52AxPNjHrxyuPKqhbFouz6ltrPNz2k0YizZ5heTfBwEceFM1KIb
	 DexmA5gEf8Van8QTAV++rgUypKXnIg0IXXPUAC5Cij/AqOQsb6lBLhmgclABcfFlh/JfP
	 CLownLilAluUywpnDqop+t/AWFfUWrnZDCNB5yVCe7Po6crCCcxkmHWhipPBgqO5mZcqj
	 Llg4oh1qRNPfI/u4EvmZkorasGYHyW8WNw0MQdOd1mQrGAgGFQjiaDM3sgf8KtT4bZ0dz
	 vn2pbKgY85xrArkYWpbovMkorWqouX40HIs9VQA5oJTQv1nBHiayClFm5gphy2zBpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cJAkL9d8;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8B9606A32D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 02:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cJAkL9d8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=eP
	/NqupUV4+kBQTgpcKIMo9z+GkPtF5Eb5psTLdWmak=; b=cJAkL9d8F6FEjvRivY
	mG/6K7kJUpNEfqfyEnhmty0N/K1ZRSJhjBPVuwtlOlZH1qw7M7mnuXhsvi3yaMQk
	AdPTP0uH/WVVuLNXUPpO3TYjPwoqQSiZG/SWoc/n1dA642/kSXq+mk59VDEI3nbV
	NYxiFSxfO1fLQVHrqB/hVncCA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnf4Y3eBNrpzvLMA--.20781S2;
	Sat, 05 Dec 2026 10:34:32 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/sun4i: reject zero-sized layer
Date: Sat,  5 Dec 2026 10:34:30 +0800
Message-ID: <20261205023430.19-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205021741.44-1-shxzhaosr@163.com>
References: <20261205021741.44-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDnf4Y3eBNrpzvLMA--.20781S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1UKw48CrW5Ww4xJFWfGrg_yoW8Gw48pr
	Z3CFyF9ry8JF1YgrZ7Aa4jqr13Ga18Wrn7Kas8Aan3JFn8tFyY9ryUKa43KrW5KrWfJw4x
	tw1UCrZ8tas8CaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piMKZPUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hjLCmsTeDhf5QAA31

sun4i_frontend_update_coord(), reached through the frontend path, computes
the scaler factors as

	(luma_width << 16) / state->crtc_w
	(luma_height << 16) / state->crtc_h

state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
DRM core only bounds them from above, and nothing in the sun4i backend
rejects zero, so a commit with a zero destination size divides by zero.

Reject zero-sized layers in sun4i_backend_plane_is_supported().

Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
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


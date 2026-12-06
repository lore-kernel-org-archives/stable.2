Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526900;
	b=zPbC3XKE6kf/jmvhDdTBMvFE+IEGlq7S6jcqlL2JO7ARYBr2MX6JtBuqFtwW6upNP5z4
	 /z6Gqv30VtKJv8ckU061NU9ECJfBuWC58R5FYOF7KOME7KqXX7DGkL+cO/4zXj+u1+yoI
	 RDnxGi9YV0vFYzzFo/hpYlkztGwofFBwt00KaPfs0sgjmit1M/PkZ4SRtssb3ALcynZw5
	 iBs0EvjEJk+I/al2GVsjGOZ3+DNppV0I7deGR1T5ombDwPySwV4UyMOLCDS8vsa00C/Ln
	 /GtfQevg1ALOQxyNS8jb9aMqL3zCQdgapQ6OzdY8ibjtyMCuRQJaddh33s8gt40KRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526900;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AmczDJdEb6kkoeeztIB1n3k1t6LFMU/eOKig7PGLv+Y=;
	b=NBrZQisBT6yoVOV39jhG1UJ5ZD2WJ1YX5ba9ZvpEideX9r5tdf4pBu+SxT2oIc0uOWQs
	 d3RK2prgZaN5gkNrmZevokbrHogaE7x5Ws5pgb2LGgbDHXNhkvICPXKPMxwg6Z+fC4GEv
	 lMavMWxw3p92nA6tH5jfDpfFCd6KNUybRFOsk+7iEvBUHDvMAodkz3v8MjTewVDIGssOf
	 ymaDxU3vj4R89eyzZYFGeeAPrGQEPYQFUoRN/lNX4rLTt+sxJZwLy59v26Y7aRZ2yn55M
	 LHxhEjicCufk5ey5ne8rxd96Wieeuoz1BE07zCpulaze8fux5cTqlTmBhdoJTngAnLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LohHmYtN;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAA5606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 03:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LohHmYtN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Am
	czDJdEb6kkoeeztIB1n3k1t6LFMU/eOKig7PGLv+Y=; b=LohHmYtNHFlp5mZ5o+
	XfA4Ih6L3cb8O0A3UmFldENoDQk7NtKFJay/lHSOUwgi+9iwc+QnqQa8sHtA3Osi
	IgCyUUXMHFU+0HKhQZIMtyNbizSmsYsX3zZs0caFDTJjSDf54Fdc3pbE5Q5RpGoe
	QIs4OBQVsEmUmnzhjF28MAvzw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBXzBsT0xRrkmFKJg--.38835S2;
	Sun, 06 Dec 2026 11:14:28 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Alain Volmat <alain.volmat@foss.st.com>,
	Raphael Gallais-Pou <rgallaispou@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/sti: guard against zero sizes in HQVDP scaling check
Date: Sun,  6 Dec 2026 11:14:26 +0800
Message-ID: <20261206031426.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PSgvCgBXzBsT0xRrkmFKJg--.38835S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4rCr1ktr15ur1fWr15Arb_yoW8GFy7pr
	ZxJr4a9rWfA3WjyryxA3WxZa4agayIq3yjgryDuanIvr1rJFWUXrnIg3yaqr97JFWrG3yr
	tFn3KFsxuryYyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pND7sUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hTZGGsU0xTspwAA3I

sti_hqvdp_check_hw_scaling() computes

	lfw /= max(src_w, dst_w) * mode->clock / 1000;
	inv_zy = DIV_ROUND_UP(src_h, dst_h);

src_w/src_h and dst_w/dst_h come from the atomic plane state (crtc_w/crtc_h
and src_w/src_h, the latter shifted down from 16.16).  dst_w/dst_h are
clamped to [0, ...] and src_* can be 0, and this helper is called before
the MIN_WIDTH/MIN_HEIGHT size validation.  A zero max(src_w, dst_w), a
mode clock below 1000, or a zero dst_h therefore divides by zero.

Return false (which makes the caller reject the mode) when any of those
denominators would be zero.

Fixes: 4fdbc678fe4d ("drm: sti: add HQVDP plane")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/sti/sti_hqvdp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/sti/sti_hqvdp.c b/drivers/gpu/drm/sti/sti_hqvdp.c
index 360d213..ad07ad0 100644
--- a/drivers/gpu/drm/sti/sti_hqvdp.c
+++ b/drivers/gpu/drm/sti/sti_hqvdp.c
@@ -741,8 +741,12 @@ static bool sti_hqvdp_check_hw_scaling(struct sti_hqvdp *hqvdp,
 	unsigned int inv_zy;
 
 	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
+	if (!max(src_w, dst_w) || mode->clock < 1000)
+		return false;
 	lfw /= max(src_w, dst_w) * mode->clock / 1000;
 
+	if (!dst_h)
+		return false;
 	inv_zy = DIV_ROUND_UP(src_h, dst_h);
 
 	return inv_zy <= lfw;
-- 
2.53.0


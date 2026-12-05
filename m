Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437077;
	b=jqBMkQDm0ZPSAZmv+VtJHUphq0KeyObKtRcbVtluOIYdhqLXoT6TfdQAgeQP5pRr72Ia
	 RSXQ/zwtx0iAfUG6H5xu9956B6r1bBO/ju6nXs3fvXHhKRMx+jkIWrgjNVvzaOyGBrbEt
	 h4eHRw3vECT9mPgAwzynvgRcbpRBDk6+Fw/Inz6xJ3qTA5TjfPITPJB0IgYgGOnOIMmyt
	 t7qPjuvuEriR+gkyOV/C3+sqiZXtW5g49LM8YOIik+gU5QgxxeCYmCuTMUUQzXgHPP732
	 i7uOYALEKy+vh9XLh0KeZ4K6DcVg713FblZQwwNjrm0Dgi4Oxv1gpYaC6BO0rdhWcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437077;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8a45zh7XmdAGN8kxSZaXqYo7fTZofEUV5ikr5XoOSYM=;
	b=t6byyJq3NZoXtKNe0zUdlrS0MPLLZHos2tSS0940aafsc6+MkpIAul0NPr5W3LDeNm5B
	 x+im96dvWSu1Bb/khahpyT8vBgrlW+krxP5x1RQX+5Dvfg51PX9WFRaG1Xv3/BRhML3I0
	 iEoXtpt2oHVvfN5tjn8aeECd+ZLG7gPRoeLQjUZW0vXgIGqMgp0VfwdGR8kRepHXcgt73
	 D01e7WgZ7j/h5RXb+0RNcxRItzim/rbullr900E67PMka8wRt6x/8ExfrN0MY2lWboJD+
	 87x1f/RncZsy1fo1RklR9XguXtgymsyGGGxfAWXSmwQbf4d3mVuWrX/7v8bwd+P1I2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lvy15kY2;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A550606A322;
	Sat,  5 Dec 2026 02:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A550606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lvy15kY2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8a
	45zh7XmdAGN8kxSZaXqYo7fTZofEUV5ikr5XoOSYM=; b=lvy15kY2ilZ2P55HaJ
	Xom+Nw+WzUmpuSrs+2J+2qFA13f337KO3r1UCZxQX7QD8+QQKI+KBsYfdUmDzlV2
	48W5UE/XAag+WfO4038T9cjGKgRntlfJDRvTj/plIsWEA1ct7Em2cMolaQuE9ooe
	FMh+CH+MvAWJTQTScGBMhWTl4=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAX9RA4dBNrukrfMQ--.21455S2;
	Sat, 05 Dec 2026 10:17:29 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Inki Dae <inki.dae@samsung.com>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/exynos: reject zero-sized plane destination
Date: Sat,  5 Dec 2026 10:17:27 +0800
Message-ID: <20261205021727.24-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wAX9RA4dBNrukrfMQ--.21455S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFW5JryrWrWxKryDCw43Awb_yoW8XF1fpF
	47CFyayrW5Z3y7JayIya12yrWfWaySkF92gFWfCrZaqFn8try3A34ktF9rCay5JrWxGw12
	yr1DA3sxGryUCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR189JUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hnKCWsTdDm5sAAA3I

exynos_plane_mode_set() computes the scaling ratio as

	exynos_state->h_ratio = (src_w << 16) / crtc_w;
	exynos_state->v_ratio = (src_h << 16) / crtc_h;

crtc_w/crtc_h are taken directly from the userspace atomic plane state.
drm_atomic_plane_check() only bounds them from above (against INT_MAX),
never rejects zero, so a DRM atomic commit with CRTC_W or CRTC_H set to 0
reaches this division and raises a divide error.  The check runs before
exynos_drm_plane_check_size() as well.

Reject a zero destination size in exynos_plane_atomic_check().

Fixes: 3cabaf7ea704 ("drm/exynos: add ratio calculation")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/exynos/exynos_drm_plane.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/exynos/exynos_drm_plane.c
index 020e8c9..285ce08 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
@@ -238,6 +238,13 @@ static int exynos_plane_atomic_check(struct drm_plane *plane,
 	if (!new_plane_state->crtc || !new_plane_state->fb)
 		return 0;
 
+	/*
+	 * A zero destination width/height divides by zero in
+	 * exynos_plane_mode_set(); the DRM core only bounds these from above.
+	 */
+	if (!new_plane_state->crtc_w || !new_plane_state->crtc_h)
+		return -EINVAL;
+
 	/* translate state into exynos_state */
 	exynos_plane_mode_set(exynos_state);
 
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749126;
	b=KCRL81rLePRzCQf8Ipdr8wY8SBreuLa1DjxWibVkB5A8AH0oCORji9TOMEJM+LmG4LU5
	 UfCzgtM0uRBBvIbmuFnnCmTAc8Rw4RToBvXdRv20OJMQuuMCBZJ5PaNdtizcBoQHewXzA
	 FaHT38rJrQMPh2hoV2DY32tVAv4lNs3g9I2uhotw0Txb7sYjYZuGvmlSa0JesELBiBuIf
	 SMXth06FEIrVmMNBO4xbAyfbJ7WDj2ERVHEt/6XDn1MsWd7RnB+NIbWUyGpCKmwsytHLk
	 KhFb2KntZdMrmWG0hpWFzSSQ56Yp5nF5+NIKxur/MUdteiFtqaRQy/qg2gRVgZEM2fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
	b=R8tJIbfd3xOH4Hlo3VcmjbXNHGiEur7ieHgzvoMEK6axhcMC0YsUMx0qwoDgYpJpKu9b
	 Sh8hqvfui9y+N5OfF20VZupf2HUws2ZUEIt8oMWO8HD6Cqi6EbFlzRoKdsDgAv51AQ00x
	 B7Hcx5Ai8aVYAUuTtiZVpx19ngTkre2HpwsUFApY9MEZTYeI0xEmxUFH2Z/rVkq3d/LoP
	 uAHCEcj9F43qIsae86/JxVVCV9rYvf4l9WSXKtsuZY8KSmexIZreRxAuLWr5cuIX3x/wG
	 Is0W4I8Qmk9GciXFy+4HzXT+hrURsDOPV3411yItMzb5iUfldwv9KU8Wnnz8LKpWY7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwKBI3U4;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5116A606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5116A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwKBI3U4
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so11131947eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749125; x=1799353925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
        b=zwKBI3U4klBGUILrbLBrtFLcZCSEOfiDqe2pRfsi1zdNVJSJwRVmHm0jFgmhuPn0oe
         wR9OKvGuYEorckLjkZhHq7DKwGibYawnDieHHb/q0sSitV7aPT9N1wGYoSxZ6Q3aPf9M
         3+8mN23LR147mebIf07Gugl0BxnDRFU4tzxYcUE416Ek85zvJLcY3+C1n/FRtBnRwoUa
         i94jFrUhbaypC0l+Nkmnek+nfFyPZRyVBQrqtUzV8hxUqHVV/iIF9s2MqT0i9oNjaILy
         CLz4G/Epdizj0cYMdiDZylgHumh+mvFW363VZ5jkldBcbTgQKLsm5blHFvLZq5ehDgJR
         H+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749125; x=1799353925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+TVYrb8rZLznv0enV2Stypt0p0aOd5jO7/egDoYJ1kQ=;
        b=SM8+RGublEVRaOlWtFeqQGe6Ii1CICNYoEAdjly+FZz4XljHK4WSqegGgsgF6IICVi
         eEvSB1Owy1hyxYsdAyyfdIm2vL4s+kbOp1cBzfzZ3dVxBw/w5mu7uTXL2/2ldU/DMl9I
         TqmAi7ExKfTyQlGGiFz7EWKRg6LeVYCTTo4VdfbQZ9+JEhgZGLITdHTEsOZPJwKbD3Hd
         6rQY9QPQtB+UoWE2MK9eQWxLtE4HiDjWbf+O0G4TKCotNwx9+LZWAZ3UkymHt465NsQN
         W9GoZTNtT73kV9ScF3O9R05iKaOhHPj82VG0v+M8J+Ty+Wl1XuXipAySEGdGB3s86R7j
         wVeA==
X-Forwarded-Encrypted: i=1; AL+hErHY96QH+CktyPUzbiXWcGM4SEZ+FYSJWqfEkjyW1qxm0iC5nbB/MHsKwMINt09NW5c+x48kjWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXe5YS7AXF/EQfujS29NLSEgN5lRhliIQ3AZJ/CQxoyC6KzBN/
	/YpjMMTwTEgTcxnTIAu94AO3MH9NpPUhtY7qrWLhKOojFijKAbMqJ5Jg
X-Gm-Gg: AZFdTZdqVFopJIES6UZ+bp2UGRUNm247uNh57wnj0Pl5lArVUjQHFRmP4jw6TnQkxg5
	T00HYBKY2wC3QSq47Z46kxGN/rw2OsP2o49jmEkoljPuE4aGb7vMyoMKLiysAOPhpvyx07z7D3l
	YxJH6FKN5sZpmIacPg1EdBJtXy9bqTfmUZ3AXXLeo7P/OBMQ8LWoEnccLX+eHkFGDx+Db2HmeCz
	Bkz120A2KWIf6VbdRo5zG5P1gLxnONKf4TEZof0r5KQxB/KDhE0UONf/cbnw7oW6yDd5JpqfH/A
	F1Kpf01/1esCPTz2olZpV4VyD29rvUoDyHB9G3qqvNiQS0xLlYb27Uf3n/CWFcL4pwq3IXHGMFy
	mEHJRm1iETDgymtBGbLLUpwdd4Tz7VLM5cuA6W7TDAhnPkg7c+fjWi6aF4DHb1YfJnuDNl9YD5D
	0f4d71ssywtvVV4nYUGuqWVgSdBxEUx5XdpTlA2aoURbKAA28ykInOW7+5HvR/gD0YxWEObDpHd
	EI5F17dwy4kuMrb1JJ3aknc18cyrxmTNRmaYPaWzUGp+eXbdcvf881bn/24bR9dxelS14eFqd/K
	acM6sqoJYkz2CP15SfcSuogqM8+Ypxw4bJ3GznusqNXpcGUNIHmi2mkl
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38b182e1c5fmr41968985eec.19.1798749125327;
        Thu, 31 Dec 2026 12:32:05 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm60555160eec.21.2026.12.31.12.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:32:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: clear runqueue_node after G2D wait timeout
Date: Fri,  1 Jan 2027 04:31:58 +0800
Message-ID: <20261231203158.3229135-1-0xbeac@gmail.com>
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

When g2d_wait_finish() times out it resets the engine, completes the
runqueue node and, for async jobs, frees it with g2d_free_runqueue_node().
g2d->runqueue_node still points to the freed node, so a later
g2d_runqueue_worker() completes and frees it again.

Clear g2d->runqueue_node before completing/freeing the timed-out node.

Fixes: 134a0fe98471 ("drm/exynos: g2d: wait for engine to finish")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dde591 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1004,6 +1004,7 @@ static void g2d_wait_finish(struct g2d_data *g2d, struct drm_file *file)
 
 	dev_err(dev, "wait timed out, resetting engine...\n");
 	g2d_hw_reset(g2d);
+	g2d->runqueue_node = NULL;
 
 	/*
 	 * After the hardware reset of the engine we are going to loose
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


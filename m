Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254871;
	b=xBOD8m4ZB8Eb/RDm8+KaDOcC0XOE9xN1GhYsKO5lVvWYHj/ZvvGglgt9oDYfh7KOD3v4
	 /Nlo8O9b0HF3xsEHq9+N4QZmF0R97ulFEgWVZJ5qM7vZ283reQDzQBpTWoEMtxCnEyOl4
	 IIDj1UTUMNKpPjw2I7sCWcu0vXo3A2Nnx9NYNPoY9PC6p/X1WdoEojNUzEdDgQUGEqzl8
	 OSQs6cexq56NZCv/LjqTZnXRF4mfAfJke8/EjCUCuPZSJY8FHIsOXHYNm54wZF85vunkt
	 7dt+5LbbCpyJFPRWdEfaE3BZEyLXQ+3r/kE2oPzLcqiQsu0tzPSJ07KRksickWFbsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=W1mkk38MEP3WIwplCoe65K9rWekAXtFTdsXbSt3aybI=;
	b=pWM1AFs3sdaxOKbsID/0nV+qwsT1bRa5Can42cz2g5H3K5ulOl2Mdc8NNR+XBF8rouEY
	 2mLClhYVoD7UfFOegD9lUBTFhRViK1SeJu+kbQrEcEIXIx2uogdLuZ1F6hdPPFveZTj+N
	 JG9C11aHy2cYzocExOQtgmGmYm5e2irhQaBWjj8MPU6Ne34blW7lMFuxoRTV1kuJ0s9Dk
	 4cCQ3D7e3SYKF4bhTKP7HPNwO7VbVGFewBZof+vYwViXGgX3g/Bw1uVIA3HObAWZJDv2J
	 TIoYyORvWxewlqFC1nc/nN1vyvtRPgpIwnx/4OHJwL7msRVrmGpR5zzjiLaAXqM2fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="PWmhZ0/6";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D8A606A31D;
	Mon, 14 Dec 2026 13:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PWmhZ0/6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W1
	mkk38MEP3WIwplCoe65K9rWekAXtFTdsXbSt3aybI=; b=PWmhZ0/6Ppc2VoufDf
	6CXalSLSLf+FnkB0TbaDsX3S0NlFhLa3jUmdzHHzIwcHEqz7GmRbBxSwKqFXeKdR
	LerZfhROQYRMH5DptI0JyWTXmO98sxmG3biMmZK8JFzMTH7UA9ITCUZOMUo8SDpo
	TS8HAd0bXSI14dcUpv93Robcg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXv7+z7h9rAmSWOA--.30893S2;
	Mon, 14 Dec 2026 21:27:15 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: mixer: do not free devm-allocated ctx in mixer_bind()
Date: Mon, 14 Dec 2026 21:27:15 +0800
Message-ID: <20261214132715.227905-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDXv7+z7h9rAmSWOA--.30893S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrW3tw1DCr45Cw18Jr15XFb_yoW8AF13pr
	WxCFW5C3y0q3y0qFyjy3WIyFy3J3WxCFZ2g3s3C3s3ur1Yvr1Yyw1FkFy2v3W5Cr97Xr17
	AF4kJry3Aw15CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jG38nUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RSL22sf7rQbQwAA3f

In mixer_bind(), ctx->planes[] are registered with the DRM device via
exynos_plane_init() before exynos_drm_crtc_create() is called. When
exynos_drm_crtc_create() fails, mixer_bind() jumps to free_ctx and calls
devm_kfree(dev, ctx).

However, ctx is allocated in mixer_probe() and stored as driver data,
while ctx->planes[].base remain linked into drm_dev->mode_config.plane_list
until drm_mode_config_cleanup() runs during bind unwind, causing
use-after-free in drm_mode_config_cleanup().

Match sibling Exynos drivers (such as exynos_drm_vidi.c) by dropping the
devm_kfree(dev, ctx) error block and returning PTR_ERR(ctx->crtc) directly.

Compile-tested only on x86_64.

Fixes: 93bca243ec96 ("drm/exynos: remove struct exynos_drm_manager")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 9b210ff7449f..7c59de2c887a 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -1201,15 +1201,10 @@ static int mixer_bind(struct device *dev, struct device *manager, void *data)
 			EXYNOS_DISPLAY_TYPE_HDMI, &mixer_crtc_ops, ctx);
 	if (IS_ERR(ctx->crtc)) {
 		mixer_ctx_remove(ctx);
-		ret = PTR_ERR(ctx->crtc);
-		goto free_ctx;
+		return PTR_ERR(ctx->crtc);
 	}
 
 	return 0;
-
-free_ctx:
-	devm_kfree(dev, ctx);
-	return ret;
 }
 
 static void mixer_unbind(struct device *dev, struct device *master, void *data)
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24


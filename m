Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462150;
	b=Ndwk/9g8iz2rD9GJwvo5AyTDGNasPNnkmzP2hg+8c1zXfU9wW58SaKIitql1jsm5oiCg
	 WyfC9ZdrZ0H5AYORENAkzIwf0Pi2ODYoXtPykhTlYGheSB/ZTuDl1lDhCAer6xId/xYuO
	 2IvY2oTzv3pSLwXxaQW+iDnJDWsxvuDOQgmDvV4R7vPwSTlyh2GKT+z63nfzstPlrUfWS
	 vb2fuMuMq17SkfBEGu/3dMnOG8d9rrfC+5ztc1L43B8HBCa9k8mInQuRS2KkJ7jbIJ64i
	 G52xg/qO32u6SA8ADH4Q/da+X4L1rBaO0jtLbJw4moLnF1mzYYcg9YT6iai7hRDNqrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462150;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Y93hbsjOoDN+M10I2ZHxJfYf/criJrKqpYNNTYEbcYE=;
	b=SYoSSQ0wvS8ZFLHvCTki0rw1+ssE1+5izPSSYNfDB63k8OYRsWY3u8n04blUNwD+MCnu
	 6GIA7FPsnv3rChPDNcnfdW0H86W0oF6Gq9hBJY3YyKOYwVgTHqOqBYiLwhdE8Ay8Jyc9e
	 QsT0WOjp9WclF4qFY6LJsxPuJR2yQf8rz+5s+7hfps6AHwpTOLPNWGsuZ1phdbD7wguim
	 /lHvLdK6DaouwAWFDtOlk0hUaT5fAfZvi5HlZWaGHmTQ0T+wskVIkexzLGZ8V6nOyR3Me
	 bEvPLUaEn1NLKOrHP4asJMbw38ssJca8yfRsI+HsIMI0lgfTpPcxn2UHHR0nDBgwC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Mk/G8oQs";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A15606A6A0;
	Mon, 28 Dec 2026 12:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A15606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Mk/G8oQs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Y9
	3hbsjOoDN+M10I2ZHxJfYf/criJrKqpYNNTYEbcYE=; b=Mk/G8oQsBFk0Yy827N
	1Nk8wWPz7nwNUyPP2HonyyTvTmP16a2oiXeJOU4w5HVknCO8KInS+ptktTovBRyo
	ZHQDS0Am6+3FjVzGEoJ6LwZtTPidRZZgi3nUTUCuTIt1lIRxBut4a45RymQ5+YZh
	Nd1DqCzQPWxIpneJgRrntjL+E=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnz+psWjJrYblPTA--.24225S2;
	Mon, 28 Dec 2026 20:47:42 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	gregkh@linuxfoundation.org,
	sakari.ailus@linux.intel.com,
	j@metarealtyinc.ca,
	i@seaslug.moe,
	arpit.saini@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/atomic-helper: hold modeset locks while resetting modes during resume
Date: Mon, 28 Dec 2026 20:47:37 +0800
Message-ID: <20261228124737.3875-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-01-drm-msm-cover-20261228@163.com>
References: <river-01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:_____wDnz+psWjJrYblPTA--.24225S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKrWUCF4fCrWUCF4UXr15twb_yoWDZwb_CF
	1UXrn2gr9xC3409a1FkF4SvrySkFnrur4rG3yDKaySyrykXF13Z3s0kry8uryUXF1rtFWD
	XanFqw13Ar17AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnrsqtUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A4ZHWsyWm7O5QAA3g

drm_mode_config_reset() destroys and reallocates the CRTC/plane state.

drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
a concurrent atomic commit can observe or use state that resume is
replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
serialize it with atomic commits.
---
 drivers/gpu/drm/drm_atomic_helper.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index 285aac355..d251f749e 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3920,10 +3920,9 @@ int drm_atomic_helper_resume(struct drm_device *dev,
 	struct drm_modeset_acquire_ctx ctx;
 	int err;
 
-	drm_mode_config_reset(dev);
-
 	DRM_MODESET_LOCK_ALL_BEGIN(dev, ctx, 0, err);
 
+	drm_mode_config_reset(dev);
 	err = drm_atomic_helper_commit_duplicated_state(state, &ctx);
 
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, err);
-- 
2.43.0


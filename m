Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474374;
	b=Q7aoo3h3WG8uatwTSqnrX942OYgZQL+v+EKBi8XJ9rGQefmyCqPYOKtBOzm0HHWXhocf
	 2jPGhGZGOeTmG3c2LzfR3MaxxbZCsPB/jnalGT94sEQr2YSJKT0igKnTfMW29b8rFNa8x
	 HZU6H8EBLolw4xnyj4g3+YTUrUyKseYnFjzRA1YciiRLFH9SsIZUsD2zS/PE4OPm1qa25
	 VlS4vIYOFUxI2rkuvX7KSGp2suuCfwZBPwlyGawJeHsfcSxj5D7+NTwtlKsZzJ4I5EnRL
	 txF2vz6jqI1YnwYPCAXXxFL/dFsTSQOhAeU4H84nnwpH1nNyvrHZCP313axVw39fDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474374;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=4M+BpdeTiKGOy2+y2ltYa6U7Huksmwc/+vgXyJYShG4=;
	b=ygzubrdApGETbeMJrYEjm4NAnrnKtgcB9/qVXlmTf99oPi/CIxdaRlGh/Z4w0rMqrkTU
	 A9k03v6qBLXDRv6g0+TJBBFDDGb8WpZMcFOuNgUMryiAKeAEE4p3avmJOr++Rah1w3wN2
	 G2dlDv9wYEPndmcHuZHe2l1ENu2B/DGLnVs9UnZgWZPEgAVlFTHTAhuf0Xw6Bpz5P9aRZ
	 9TPQJdx7jcyHHxBw4DNWIFeblQWOy4W2igdtamUowRl4XKY18cJ7C36KqbtGL05elAO/g
	 z7SglJzkxaz8EeOJCJz4QK4B3ByG0K0lg2MavMpkweFI2Ezj6ZJhdtVTzYIjgqEfIJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HSroXFjQ;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C42606A31F;
	Mon, 28 Dec 2026 16:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HSroXFjQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4M
	+BpdeTiKGOy2+y2ltYa6U7Huksmwc/+vgXyJYShG4=; b=HSroXFjQ+/gWEWaMNE
	/Ve0XrHrxZ4FYWZgtHjnAKqteLHjnY6ZV175wLXVI0ahpLa0bLx0Bbrp8a/JS5p6
	g7313ZSCGIs8jne2z6o7ExB/IfAHXHWEdCqrn5+JiZcXeI/wJQyMDFKqq7+TjPD4
	jmb0SQzzD3ebF6oMHFScbyVU8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3X0RVijJrFZnjSA--.57369S2;
	Tue, 29 Dec 2026 00:12:07 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robin.clark@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/atomic-helper: hold modeset locks while resetting modes during resume
Date: Tue, 29 Dec 2026 00:12:05 +0800
Message-ID: <20261228161205.27640-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-01-drm-msm-cover-20261228@163.com>
References: <river-v2-01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3X0RVijJrFZnjSA--.57369S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKrWUCF4fCrWUCF4UXr15twb_yoWkGFb_CF
	1UXrn2gr9xC340ka1FkFsavrySkFnrur4rG3yDKaySyr92qF13u3s0kFyruryUXF1rtFWD
	XanFqw13Ar17AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8yrW5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BcfI2syildGbgAA3r

drm_mode_config_reset() destroys and reallocates the CRTC/plane state.

drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
a concurrent atomic commit can observe or use state that resume is
replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
serialize it with atomic commits.
Signed-off-by: River Zhou <riverzhou2000@163.com>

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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439438;
	b=EMUWFUcJyAcUn2g5SfNpalwDntc/Z0MsualORiY3CJbsRv/dRcxrL+5DgPJFjnre+ZQa
	 mq/Wp/LzUIYMrON4EQ8bYnJsI03ujjdcNWN+0POK1Vui8GSAZNE2vBIMDaJvJSQjmcv2w
	 v6nHBGxCzDzNDWYA7dF3xI9TSBvZg9UlIIgr8HR5ih7VLRlkUKnoKses+nVS5ls6+KkkB
	 1YdGdND/UljHAItaUBssmLbIJiAgau2QW3nxUzbKc4rOLzcPdIZd6UjQd04d5YEuqx0nK
	 t4KctoElvmtVBQ1rgN4hWT2WfgSl19nBeZmbqy5g9HeNA/LJL/j8OkpomR2P3ICWvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439438;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sKBjMGCN81eI6meDikNp7TgttoHPZH0qoAC/UAzsHvc=;
	b=SRRSVsnNpsXBSMStVcft0KZdHRWT6UsdR1PbNOvJ70mA2Le/M9PU+neMxsaaPTWwwoIx
	 RooZgnVNP8ZpxYw/zkQk7yTVeR15YH16lFlEcM4XR90mF90B6R1NU5P0Udtuwye7Hh7xU
	 FEarVWCRoL7WUn3IENCsGEFGWuuhrYsTwro1aVyGyHGzEkQI1McvGnOIc46yafuGATIfF
	 P9utNUY1jfkCsxZCJJZaiOWzG9XM8g5n5TumysvDJMYpD9Cn9D43WRKcNR4TjvBCimgYs
	 zKfdxDl+hQddeDbwGS4xSIG7EELdIVrwvaVYWLa5zxwx6yamtmtb1aqdJH7X5uDzm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K5FInBSb;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B6460A2621;
	Mon, 28 Dec 2026 06:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B6460A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K5FInBSb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sK
	BjMGCN81eI6meDikNp7TgttoHPZH0qoAC/UAzsHvc=; b=K5FInBSbVqhn9DFX5B
	jZuHWOPSpV62x0xSyENM3f90ige/01zxjqbOow49wu4JDtMpqkebLWEMUDtREWHN
	R3M0KlxPcpprUCJlYlPfrOtjkRvoYP+Zwm+ZIrRBVcdk+3z+sb4ZXVf5tNhtkXVV
	nm8ZPyijrO0PJ9ZApbjycM3No=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnP_6iATJrO1ogTA--.62501S2;
	Mon, 28 Dec 2026 14:28:51 +0800 (CST)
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
Subject: [PATCH 11/13] drm/msm/dpu: count the pending frame before kicking it off
Date: Mon, 28 Dec 2026 14:28:48 +0800
Message-ID: <20261228062848.1644-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wDnP_6iATJrO1ogTA--.62501S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DGw47ZFWkZw1UGr17KFg_yoW8Cr45pF
	W2qFn8JryUXr1SyasxJFn5AF45GwsYgFZrKrZ0k345Za4xZw4jkrsayF9xWryUZry7Aw43
	Wan7Crn09Fy0va7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jmzuXUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wTQ1GsyAaTi4wAA3W

If the frame-done event is handled before frame_pending is incremented,
dpu_crtc_frame_event_work() sees frame_pending==0 and ignores it.  The
following increment is never matched, leaving frame_pending stuck at 1 and
dpu_crtc_disable() timing out after 60ms.  Increment before the kickoff
and undo it if the clone-mode kickoff fails.
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 42d0a529b..8bf11fb09 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1105,9 +1105,19 @@ void dpu_crtc_commit_kickoff(struct drm_crtc *crtc)
 		}
 	}
 
+	/* The frame-done event may be handled before the kickoff below returns. */
+	if (atomic_inc_return(&dpu_crtc->frame_pending) == 1) {
+		/* acquire bandwidth and other resources */
+		DRM_DEBUG_ATOMIC("crtc%d first commit", crtc->base.id);
+	} else {
+		DRM_DEBUG_ATOMIC("crtc%d commit", crtc->base.id);
+	}
+
 	if (drm_crtc_in_clone_mode(crtc->state)) {
-		if (dpu_crtc_kickoff_clone_mode(crtc))
+		if (dpu_crtc_kickoff_clone_mode(crtc)) {
+			atomic_dec(&dpu_crtc->frame_pending);
 			goto end;
+		}
 	} else {
 		/*
 		 * Encoder will flush/start now, unless it has a tx pending.
@@ -1126,12 +1136,6 @@ void dpu_crtc_commit_kickoff(struct drm_crtc *crtc)
 		}
 	}
 
-	if (atomic_inc_return(&dpu_crtc->frame_pending) == 1) {
-		/* acquire bandwidth and other resources */
-		DRM_DEBUG_ATOMIC("crtc%d first commit\n", crtc->base.id);
-	} else
-		DRM_DEBUG_ATOMIC("crtc%d commit\n", crtc->base.id);
-
 	dpu_crtc->play_count++;
 
 	reinit_completion(&dpu_crtc->frame_done_comp);
-- 
2.43.0


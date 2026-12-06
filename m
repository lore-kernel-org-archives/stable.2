Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531308;
	b=PQlPHmc5IGVo/pCru2WuDvM0TGdFbOv+AJQ/fqz2ilYE0nHmZpR8rP+oPPViumOx56V0
	 LctWoTsRVg/YDTg6M+oH0X24dimMOc2QIRO7Iz59ggXnPVuy0HNskrXTi3XfbAW+J6ade
	 AyBCd6RyxSIjc96ILu0GviYQMNGKBVVGx1Dc+DCE2YJBVwijFLuA1aEFu1FbcvCf0vuD4
	 nLa/3XsnJZkJSTgLQbZsWZmjjNYQYjHwZQNF86JzzMM4BolUhKwracFITc/LVkGjqtAeV
	 sZkdT5Vz8ZRFJRVv5RmL/WKVMFcXrywh7a6qRXv4uoRa5QMP1WNlIBWE+KShUy5CyrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531308;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nzBG3xhEuZCa50/IVJE8EH/znD5OLmb1+pK3S2+S+1U=;
	b=EBFvTScMfUOB9bdN0RvkSquZhC7+N1aRzOpoG6f6eqsjAp3PFoUNxkzXLtarTvZ6MtLl
	 yv0CG4r0rf/Gqv8ukWxqm+/PaVYjAo1HR2T1pkqMBJFV6G44zze1DhP33xwA3s0eSEFwt
	 G4gA9kEV/bjN7gaToTGeNmeGCHMOaxK6SEAGSRlofJhuh4x22k0iPSBeKOCnTxZ7TG4RI
	 vQn0TPIXDrODVD8Hrqb8CD8v7Wl7H+HY1ko9FGf3yFYMOAPFB2z6zu2hZ4AzjngrNuMbD
	 Nd6/F336gSXHQMqxnKz7sZZfJg8EH1Iyw+atA9VRxLAVdv4AUUB9no8OlCHYET77V2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="aGYGn/TV";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5F7606A321;
	Sun,  6 Dec 2026 04:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGYGn/TV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=nz
	BG3xhEuZCa50/IVJE8EH/znD5OLmb1+pK3S2+S+1U=; b=aGYGn/TVvYRXUsp4Aw
	D56P9MWGr4uxVIYYaQiQxL6xsdq9FTeSbwO87lQ9q5t88rmKqqoMYQ1g3SUdcw43
	agVpVgyxs6MSl3veHDBkXjojdxFdvS3fwF4/l0Ha+PrS/UL4qPPapyFbsKS8oOlo
	Kk83QDfVZ9HIHquG/XkJ49Vqw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgC3InQp5BRr0jfQKA--.54622S2;
	Sun, 06 Dec 2026 12:27:22 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/msm/dpu: avoid division by zero in plane bandwidth calc
Date: Sun,  6 Dec 2026 12:27:20 +0800
Message-ID: <20261206042720.42-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PygvCgC3InQp5BRr0jfQKA--.54622S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr43KrW7tF1UCw13uFykKrg_yoW8CrWfpr
	W7AF1rA34DJayava48GF4Y9Fy3ua1I9ayIgr9Fkwn3ta4rt345XF4jyF9agrWUZa9xGw17
	tasxAFn0yF4SvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMzuAUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QojYWsU5Cp5EwAA3+

_dpu_plane_calc_bw() divides by the vertical blanking total:

	vbp = mode->vtotal - mode->vsync_end;
	vpw = mode->vsync_end - mode->vsync_start;
	vfp = mode->vsync_start - mode->vdisplay;

	if ((vbp+vpw) > hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw));
	else if ((vbp+vpw+vfp) < hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw+vfp));

drm_mode_validate_basic() only checks that vsync_start >= vdisplay,
vsync_end >= vsync_start and vtotal >= vsync_end, so it accepts a mode
where all four are equal.  vbp+vpw+vfp is then 0 and, since
0 < min_prefill_lines, the second branch divides by zero (dpu_crtc
mode_valid only rejects modes that are too large).  Such a mode can be
supplied through an atomic commit with a crafted mode blob, or through
the legacy SETCRTC ioctl, which also calls drm_mode_validate_driver().

Skip the zero case so it falls back to hw_latency_lines.

Fixes: 0c3d3cc93811 ("drm/msm/dpu: consider vertical front porch in the prefill bw calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
index 1a471cd..7a8032e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
@@ -146,7 +146,7 @@ static u64 _dpu_plane_calc_bw(const struct dpu_mdss_cfg *catalog,
 
 	if ((vbp+vpw) > hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw));
-	else if ((vbp+vpw+vfp) < hw_latency_lines)
+	else if ((vbp+vpw+vfp) && (vbp+vpw+vfp) < hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw+vfp));
 	else
 		do_div(plane_prefill_bw, hw_latency_lines);
-- 
2.53.0


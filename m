Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533126;
	b=NWBuzrYvLgUGw0ENekDCz4C1wIQwrmbZeCjouJuGCVHRRq8+mxC+r9RG9CmuVt0deORh
	 xpy99mTBbWyi0HoprO7a/qWkjgHbufRZyG00s9ZyyOeKpcqoOj/BtB82H7/ziXsjDtKsd
	 bnP1R1cZHvNSjD6bimuIHsz8YknlnODDz4ymsXC5NvYbSXt2kVAbAwAJ8ktW0mtj+5UkW
	 cjXmSpd1Iv0exsm15/ruei2aLhow2DyWYZNo/9GHfwdTwzDi8YrlEC2lCUqwaJXEDflX2
	 QDY7/Bqcxs6hMzGHmg0FG0/06tC3dLVpuWekJ3UfCe/9u9lq44hj6ti00oczUtKm1sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Y8zeArnkAUZsrCRT45P1mGCu/rD+/eCU6ct7oGw3BqA=;
	b=OMVdh/13KcNsIocjJsvQV/3k8YyLDWiuq3bXg+zJJRTfK1wQYShxANHMJKQwFKNmBdEv
	 hYgVB1I9VaPnHLf2ua8jbIHeOThNlNQiYtzjkqVTh7NkEKWaLvDjqzI8x+r4RWoCEyG8m
	 0K39IQnPYqvxG+8efeTxfczloecXcgLqWkGqtCMANuoiz2A0wUIzK1GqgCg/InHJjU6uT
	 0Tz4t15MSAJdIdK+xNY6CTpiXMjjbVbnK/oFI4eKUMO1IXiKHvoxmIDXdkuhbMRA/R8oc
	 6Lfy3W6KfwUm1q9QOhA3prVGFid07yz6PQtVwXHa0EpsydQxuT42IH0dp690T5HIoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="GyBKasN/";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9193606A31F;
	Sun,  6 Dec 2026 04:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9193606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GyBKasN/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Y8
	zeArnkAUZsrCRT45P1mGCu/rD+/eCU6ct7oGw3BqA=; b=GyBKasN/eAyRtC9ebr
	oPeDjOgIjwskYYkUNnOWDTUG8KXTBv9YBWxqwBnOpgSs8Kx1vUxmuPsdDipiGxUq
	zN3XSMkJczDsWhK/nch7JY0anl7xGedcOzgMqi2Jx7wZSi8VnvEUmvYoE0ZprXvf
	dMy6J/It6BUo8rzA573Krz9EM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBnvQ5U6xRrqa9WJg--.38909S2;
	Sun, 06 Dec 2026 12:57:57 +0800 (CST)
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
Subject: [PATCH v2] drm/msm/dpu: avoid division by zero in plane bandwidth calc
Date: Sun,  6 Dec 2026 12:57:55 +0800
Message-ID: <20261206045756.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206042720.42-1-shxzhaosr@163.com>
References: <20261206042720.42-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PSgvCgBnvQ5U6xRrqa9WJg--.38909S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1UuFW8GFWDtF4UKFW5GFg_yoW5Aw1fpr
	WxZFnxAw1DAayfAa48CF4Y9a1fua1I9FWDWrWqkr92ya4rt34rtF4YyFZIgFyjyrsFkw1U
	ta4DAFn8CF4Yq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zNsjbUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RbvLmsU61Zu3wAA3J

_dpu_plane_calc_bw() derives three vertical blanking intervals:

	vbp = mode->vtotal - mode->vsync_end;
	vpw = mode->vsync_end - mode->vsync_start;
	vfp = mode->vsync_start - mode->vdisplay;

and divides by one of them:

	hw_latency_lines = catalog->perf->min_prefill_lines;
	plane_prefill_bw = plane_bw * hw_latency_lines;

	if ((vbp+vpw) > hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw));
	else if ((vbp+vpw+vfp) < hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw+vfp));
	else
		do_div(plane_prefill_bw, hw_latency_lines);

Two divisors can be zero.

First, drm_mode_validate_basic() only checks that vsync_start >= vdisplay,
vsync_end >= vsync_start and vtotal >= vsync_end, so it accepts a mode
where all four are equal.  vbp+vpw+vfp is then 0 and, as long as
0 < min_prefill_lines, the second branch divides by zero.  Such a mode can
be supplied through an atomic commit with a crafted mode blob, or through
the legacy SETCRTC ioctl; dpu_crtc_mode_valid() only rejects modes that
are too large.

Second, sc8280xp_perf_data is the only catalog that leaves
min_prefill_lines unset.  On that platform hw_latency_lines is 0, so the
else branch divides by zero whenever vbp+vpw is 0 as well, and normal
modes merely compute a prefill bandwidth of 0.

Skip the zero-blanking case so it falls back to hw_latency_lines, and
return plane_bw directly when min_prefill_lines is unset, since there is
no prefill latency budget to scale against on such catalogs.

Fixes: 0c3d3cc93811 ("drm/msm/dpu: consider vertical front porch in the prefill bw calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Also handle min_prefill_lines == 0.  sc8280xp leaves it unset, so the
   previous version still divided by zero in the else branch there, as
   pointed out by Sashiko.  Return plane_bw early in that case instead of
   scaling the prefill bandwidth against a zero budget.

 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
index 1a471cd..eef8826 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
@@ -142,11 +142,17 @@ static u64 _dpu_plane_calc_bw(const struct dpu_mdss_cfg *catalog,
 
 	plane_bw = plane_bit_rate * scale_factor;
 
+	/* Some catalogs (e.g. sc8280xp) leave min_prefill_lines unset; there is
+	 * then no prefill latency budget to scale against.
+	 */
+	if (!hw_latency_lines)
+		return plane_bw;
+
 	plane_prefill_bw = plane_bw * hw_latency_lines;
 
 	if ((vbp+vpw) > hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw));
-	else if ((vbp+vpw+vfp) < hw_latency_lines)
+	else if ((vbp+vpw+vfp) && (vbp+vpw+vfp) < hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw+vfp));
 	else
 		do_div(plane_prefill_bw, hw_latency_lines);
-- 
2.53.0


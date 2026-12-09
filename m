Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778608;
	b=Yexpj5YJDuUpAzulMvBanuZgWLGzP0Bzv7iXLlCz1ZdSdKcwJxlW+w/OGbrl1e9d7MKh
	 NgUl4LefdaWjwGX17ZQMZnpl2yleMlzYuL2gsLDba5miWsrQmCpYtJx9TnRyMzYENfQw9
	 +XzKAH16RzwFSVWrNZwmWaY7YZvsFwnnbV3YFrIlDoLeqdmEoNVLdafxknOlSZPQBKvK+
	 bx/YKNkuiS85NxSrcoyokLzDktqhkD57ozPQVj87AGDfyKWDNbwAKROysoDMi+DAaD9ue
	 R2GMnvyinQnvO2PbtZ+UeH+7bTuN+DIjnbmAbX8YKgWorjfdCaZQGgjQNtn4YmNkZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778608;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vc/Fsw4KLOtJqZ2ZBkvBlXkazqHx6QF2dR0CtWhnh64=;
	b=qiPxRHAeAyUU3IVuiJySjrPQNF/PRr2pKzPyATAZMXLji+jHjHYqmIAL7izcSdVrmZVN
	 nCwfsYWQ9KfPkmbjzokS+WIiWO0StzBKa8i8X7LiEzbwcqS/UHXnN5QQx7RK59Fx8lsbh
	 l8DWi9mrWm67nnFlQkcy+xn3EpItblO7fRtlk8wT8Jgh4VHw9aSB6XazRLTEbtSJmmMbh
	 lxSVnMJs6GWfJgg7IBYPFWalf7zXPwE1aqIffIDug2cMBwG1U5tqIqApa42KRNoZbL5YS
	 w+uYEz82Vr30l9IBwP2yv2Iz81wQl7zihXNwpXp1/uHdlUaHgCiZs0VEO7+KLLbTdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nh56fy6N;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E60E606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E60E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nh56fy6N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vc
	/Fsw4KLOtJqZ2ZBkvBlXkazqHx6QF2dR0CtWhnh64=; b=nh56fy6NcvxpDJS3Ht
	ljRTGQ3rOJMSn6GkN0qq/aBrNFF9CJcjV8ZfrJT8MEk2cemkfo9pmq1QbjIIQ0TD
	X33x8zJsCpl3SywVpQk8yAJLqXPtjiM4u49ecl7Zw75bsB10Z5vffs2Zlhu7RFv6
	sFSWHYZydqw4s0ODx/BtrQXSU=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD394BFqhhrYjCKMw--.19388S2;
	Wed, 09 Dec 2026 09:09:27 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Alain Volmat <alain.volmat@foss.st.com>,
	Raphael Gallais-Pou <rgallaispou@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3] drm/sti: avoid overflow and divide-by-zero in HQVDP scaling
Date: Wed,  9 Dec 2026 09:09:24 +0800
Message-ID: <20261209010924.24-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD394BFqhhrYjCKMw--.19388S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr4kAr17WF1rXrWUuF1xZrb_yoW5Aw45pF
	sxAF47ArWfAF1Utw1xCF1a93W5ta1SqFWYgryUua1Iyw1rtF4qqr9IkFWaqr18ArWFgFyr
	tF9xGFsI9Fyjy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEIJPZUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7Qid22sYqkixTwAA3M

sti_hqvdp_check_hw_scaling() computes

	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
	lfw /= max(src_w, dst_w) * mode->clock / 1000;
	inv_zy = DIV_ROUND_UP(src_h, dst_h);
	return inv_zy <= lfw;

All the operands are int, so the divisor is evaluated in 32-bit signed
arithmetic (undefined behaviour on overflow).  src_w/src_h and dst_w/dst_h
come from the atomic plane state, this helper runs before the
MAX_WIDTH/MIN_WIDTH validation, and drm_atomic_plane_check() allows crtc_w
up to INT_MAX.  A crafted commit can therefore make the product wrap to a
value in (-1000, 1000), which truncates to a zero divisor and raises a
divide error.  A zero dst_h divides by zero in DIV_ROUND_UP() as well.

Fix both: reject non-positive sizes up front, compute the width load in
64-bit arithmetic, and compare inv_zy <= budget / width_load as
inv_zy * width_load <= budget so the check no longer divides at all.

Fixes: 4fdbc678fe4d ("drm: sti: add HQVDP plane")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Compute the width load in 64-bit arithmetic and turn the division into
   a multiplication comparison, so no divisor can be zero.  The v2 version
   only rejected a literal zero and still divided by zero when the 32-bit
   product wrapped, as pointed out by Sashiko.
 - Reject src_w/dst_w/dst_h <= 0 up front.
 - Cast htotal to u64 for consistency.
 - Delete the old line "lfw /= ...".

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20261206031426.18-1-shxzhaosr@163.com/

 drivers/gpu/drm/sti/sti_hqvdp.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/sti/sti_hqvdp.c b/drivers/gpu/drm/sti/sti_hqvdp.c
index 360d213..8d9d9e7 100644
--- a/drivers/gpu/drm/sti/sti_hqvdp.c
+++ b/drivers/gpu/drm/sti/sti_hqvdp.c
@@ -9,6 +9,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/firmware.h>
 #include <linux/io.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/reset.h>
@@ -737,15 +738,25 @@ static bool sti_hqvdp_check_hw_scaling(struct sti_hqvdp *hqvdp,
 				       int src_w, int src_h,
 				       int dst_w, int dst_h)
 {
-	unsigned long lfw;
+	u64 budget, width_load;
 	unsigned int inv_zy;
 
-	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
-	lfw /= max(src_w, dst_w) * mode->clock / 1000;
+	if (src_w <= 0 || dst_w <= 0 || dst_h <= 0)
+		return false;
+
+	/*
+	 * Compute in 64 bits: the product can exceed INT_MAX for a huge
+	 * crtc_w, and a zero result means there is no scaling budget.
+	 */
+	width_load = div_u64(mul_u32_u32(max(src_w, dst_w), mode->clock), 1000);
+	if (!width_load)
+		return false;
 
 	inv_zy = DIV_ROUND_UP(src_h, dst_h);
 
-	return inv_zy <= lfw;
+	/* inv_zy <= budget / width_load, compared without dividing. */
+	budget = (u64)mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
+	return (u64)inv_zy * width_load <= budget;
 }
 
 /**
-- 
2.53.0


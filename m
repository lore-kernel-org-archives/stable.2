Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129044;
	b=XGByCr7lqJdrX878WO/qkdEzdAEy8apZDuOoydCrSn0I02jOXCi9sAZ59EUwtodOk94u
	 rIf0xxogdGKKSc9UXDkIO/sI4bWg/ObVfu23uJagEeeclH/0x9MMLCkCe5UiK9tugZyqQ
	 h7NeZ4cHEtj+YsubG7GBQyT4pFGljl293GPBafvyNZRTtO7/ljK3EmjsRXGgidBuwPIQf
	 pepw3KKRyEOpSYVXGgPgDmrn6d/FX2p5K7TgA8GMqXq66jEZTzRB+VNbVrIv8juTd5A9v
	 V900aOaWTW3ttI0UzbEScXyvT8+Yr1XhBLA9udeRYHONejk19iZcbAwXEJLsx59Kgcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129044;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oe0IPfergo28wwCI+t1i7LJd8CVburteSwIdpGJMgoE=;
	b=FeZvBqdo/vKYLTDpI62KGmJlURMoOa5nY4Ji9CvrItLZrM965Qn4lg2INM7gLiBQmLKR
	 8ceSaa53QTHj+P4W4J21UoA16VzMWF7T/zwSYYNdaC5yRZCXpBdXS4uCy75mviLtDRGDr
	 IcsDkse1cZNYefohq5s5GSEMIPWrvtbS9uAgXB6zesNA6nOXZLd0htOqa6gjyDQ7kfWxe
	 NGIruF8U1VN7AHRtiabjqJlD2xoGeIh0HhEQq8e3ZT5Q3RVcjsZ7Ylhki4GdWufEbugq4
	 lnKslskUSO3XWNAEVyijlkgVL+FRClUow259WnT9H47j5WRm/7CkFygXJkbFJfHJtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Y3hraZN1;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39E2606A31D;
	Sun, 13 Dec 2026 02:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E39E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Y3hraZN1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oe
	0IPfergo28wwCI+t1i7LJd8CVburteSwIdpGJMgoE=; b=Y3hraZN1Ad1k6pFxP9
	6QrzJ4w+boT1JUzGnNFOF4Vse3veApxu9sKmtSdo7ADaEjKZqSK4x7KfiHstavJL
	5inAAtwYCugxNBmBE/dIjBywWL3CEIidNOcxpg4Y8SOSUHa1v2/W09BjkTc6MGyO
	KRG2nHwMlp4KxRgtxbO7U4LOQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f+Y1Ax5rUzVDNw--.52309S2;
	Sun, 13 Dec 2026 10:30:14 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Sun, 13 Dec 2026 10:30:13 +0800
Message-ID: <20261213023013.36-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3f+Y1Ax5rUzVDNw--.52309S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4xtFWDZrWxXr4rWw4rKrg_yoWrGr17pa
	1fKF9IgF4DW3yIvrsrXw47XFWYgr95JFW0gFWxCa42kFW5ury0yryjga4DuF4DG39YyF4F
	vr10kryUCa4DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0zuAUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hYwbmseAzYNsAAA3b

exynos3250_jpeg_try_downscale() divides the source size by the width and
height of the rectangle it is given:

	w_ratio = ctx->out_q.w / r->width;
	h_ratio = ctx->out_q.h / r->height;

It has two callers on Exynos3250/compatible (hw3250_compat, which also
covers Exynos5420) decoders, and both can hand it a zero dimension.

VIDIOC_S_SELECTION(V4L2_SEL_TGT_COMPOSE) passes the userspace rectangle
unchecked, so a zero width or height divides by zero.

s5p_jpeg_s_fmt() on the CAPTURE queue with V4L2_PIX_FMT_YUV420 and
ctx->scale_factor > 2 builds a rectangle of out_q.w/2 x out_q.h/2.
out_q.w/h are zero until a JPEG header has been parsed (the context is
zero-allocated and scale_factor starts at 8), and the header parser
accepts a width or height of 0 or 1.  A plain S_FMT(YUV420) right after
open() therefore reaches the same zero division without any S_SELECTION
call.

Reject a zero-sized rectangle with -ERANGE at the top of
exynos3250_jpeg_try_downscale(), before any context state is modified.
This is the error returned for an invalid VIDIOC_S_SELECTION rectangle.

In s5p_jpeg_s_fmt(), do not fail the ioctl after it has already updated
the queue state.  When out_q is not known yet, cap scale_factor at 2,
which is the limit this block exists to enforce.  Otherwise the helper is
called with a non-zero rectangle and cannot fail.

Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
Fixes: 5a71671af372 ("[media] s5p-jpeg: Prevent erroneous downscaling for Exynos3250 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Also cover the internal call from s5p_jpeg_s_fmt(), which can pass a
   zero-sized rectangle before the JPEG header is parsed (Andrzej).
 - Keep S_FMT successful in that case and cap the scale factor instead
   of returning -ERANGE after the queue state has already changed.
v2:
 - Return -ERANGE instead of -EINVAL (Andrzej).
---
 .../platform/samsung/s5p-jpeg/jpeg-core.c     | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc7..18dcfbd 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -1657,9 +1657,22 @@ static int s5p_jpeg_s_fmt(struct s5p_jpeg_ctx *ct, struct v4l2_format *f)
 	    ct->jpeg->variant->hw3250_compat &&
 	    pix->pixelformat == V4L2_PIX_FMT_YUV420 &&
 	    ct->scale_factor > 2) {
-		scale_rect.width = ct->out_q.w / 2;
-		scale_rect.height = ct->out_q.h / 2;
-		exynos3250_jpeg_try_downscale(ct, &scale_rect);
+		if (ct->out_q.w < 2 || ct->out_q.h < 2) {
+			/*
+			 * The JPEG header has not been parsed yet (or it
+			 * describes a degenerate 1-pixel image), so there is
+			 * no source size to derive a compose rectangle from.
+			 * Just cap the ratio; the downscale helper would
+			 * otherwise be handed a zero-sized rectangle.
+			 */
+			ct->scale_factor = 2;
+		} else {
+			scale_rect.width = ct->out_q.w / 2;
+			scale_rect.height = ct->out_q.h / 2;
+			/* Cannot fail: both dimensions are at least 1. */
+			WARN_ON_ONCE(exynos3250_jpeg_try_downscale(ct,
+								   &scale_rect));
+		}
 	}
 
 	return 0;
@@ -1703,6 +1716,14 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
 {
 	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
 
+	/*
+	 * r comes straight from userspace via VIDIOC_S_SELECTION.  Reject a
+	 * zero-sized rectangle before dividing by it and before touching any
+	 * context state.
+	 */
+	if (!r->width || !r->height)
+		return -ERANGE;
+
 	w_ratio = ctx->out_q.w / r->width;
 	h_ratio = ctx->out_q.h / r->height;
 
-- 
2.53.0


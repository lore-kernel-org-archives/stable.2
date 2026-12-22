Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940994;
	b=K3j39jOIj6cRC7MUJnbvVRab0JcCIVqvbiRVSkAXlNzfbcGI6PofUnzxIDocRgFdk32o
	 5SxIQseFfGxP2DfCSwplhFuOMZDZsYW95x/UGA4FYz3FRilf7WLLiuifyJ2LV5u/3hrgp
	 pV6QtoAzrptige2m74Mjzi+7f3bBSGfEeywDEGKBXX0iFUURCElePhpywcGs/DFtZe5cy
	 c8ZqzsRGIKKu3TBbj6Zzwu6pp/3SJeH+kE2CG93KtdPLK0ArakLzFdT7pGfLOEbuJc1I9
	 +gpQNxY2oTGtmAIuzjJKw8z8bqWsF0Rzrg3/voey1ZUSSeBOWGb6T8CcungEgQCbePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940994;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=I2Am8arAv4DYQKtiqePbBeWU9ugwJdgxRS2acUJeyw0=;
	b=nZeJ1TPmq2UGt9L7auWYGNJf6XDq7i0+zf+RQIDG5Rhz0zDAXzB5iho8BsoAH1pS8F1m
	 AjmFzmxDYIk2rVerF+/5j/vv7ke0+mDSqAJ5FoCnLP/LyEB1GphF8Yw4aQEi05EqfsC5b
	 RvJgxd2yH3V1hb7nQmpNGcy3yv4i2fSfN7TSmfeu2Q4/80FH3QZ5KultX6lcXSeiK0tx1
	 XPo4hb5UuU2F65ps5t3N8MqAynZZE8BuTJORmtpbTbOrajzmad48XXZ4qNJpkgrPslDCF
	 6/YhknKD0dp02vZkEyuQeEC5egkaIKCFQEt/nS5YLd1rhqaTT0SOs2Hj/ZHd4i5eXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B95RJADl;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF290606A33D;
	Tue, 22 Dec 2026 12:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF290606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B95RJADl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=I2
	Am8arAv4DYQKtiqePbBeWU9ugwJdgxRS2acUJeyw0=; b=B95RJADlDKRn3ehuko
	/mARLbfe3AiTz+5/xrxSy3I4GG5hMoR/yWSWxB9YbOxIqSIWRkNsbWNYOw4VOq/J
	aK9AFBSR7noC+MAFlLJ5bmTPNDwdoYcI1P7XPYuKL4OX7eDxUdExQ/IuNFktdOA4
	dlYGrc/ciKQhwHn/ARaMKyQwA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3fyzgZipr5twXQg--.28144S2;
	Tue, 22 Dec 2026 20:02:41 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v4] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Tue, 22 Dec 2026 20:02:40 +0800
Message-ID: <20261222120240.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3fyzgZipr5twXQg--.28144S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw43Wr13JF1fJw1rCw18AFb_yoWruF4kpa
	yfGFnxKF4DX340vrnrXw47XF4F9r95JayUJFWxC34Ika15ur92vrWjga4DuF4DGwn5AF4F
	vw1jqry5C3WDZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEtkunUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QE3dWsqZuFuTAAA3K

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
ctx->scale_factor is initialized to EXYNOS3250_DEC_SCALE_FACTOR_8_8
(0x0), so it is 0 after open() and the branch is not taken then.  The
branch can still be reached after an earlier parsed header has set a
valid out_q and VIDIOC_S_SELECTION(COMPOSE) has raised scale_factor to 4
or 8, when a later JPEG header reports a width or height of 0 or 1.  The
header parser accepts those values and updates out_q, while scale_factor
stays above 2; a subsequent S_FMT(YUV420) then builds a zero-sized
rectangle.  The v2 helper guard returns -ERANGE for such a rectangle, but
s5p_jpeg_s_fmt() ignored the return and left scale_factor > 2.

Reject a zero-sized rectangle with -ERANGE at the top of
exynos3250_jpeg_try_downscale(), before any context state is modified.
This is the error returned for an invalid VIDIOC_S_SELECTION rectangle.

In s5p_jpeg_s_fmt(), do not fail the ioctl after it has already updated
the queue state.  When out_q.w/h is below 2, cap scale_factor at 2,
which is the limit this block exists to enforce.  Otherwise the helper is
called with a non-zero rectangle and cannot fail.

Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
Fixes: 5a71671af372 ("[media] s5p-jpeg: Prevent erroneous downscaling for Exynos3250 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v4:
 - Correct the commit message: scale_factor starts at 0
   (EXYNOS3250_DEC_SCALE_FACTOR_8_8 is 0x0), not 8; describe the reachable
   path through a previous compose ratio and a later degenerate JPEG header
   (Hyeonjun Hong).
 - Correct comments in s5p_jpeg_s_fmt() and
   exynos3250_jpeg_try_downscale() to describe the reachable state and both
   callers.
v3:
 - Also cover the internal call from s5p_jpeg_s_fmt(), which can pass a
   zero-sized rectangle before the JPEG header is parsed (Andrzej).
 - Keep S_FMT successful in that case and cap the scale factor instead
   of returning -ERANGE after the queue state has already changed.
v2:
 - Return -ERANGE instead of -EINVAL (Andrzej).
---
---
 .../platform/samsung/s5p-jpeg/jpeg-core.c     | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc7..0c3e3e4 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -1657,9 +1657,23 @@ static int s5p_jpeg_s_fmt(struct s5p_jpeg_ctx *ct, struct v4l2_format *f)
 	    ct->jpeg->variant->hw3250_compat &&
 	    pix->pixelformat == V4L2_PIX_FMT_YUV420 &&
 	    ct->scale_factor > 2) {
-		scale_rect.width = ct->out_q.w / 2;
-		scale_rect.height = ct->out_q.h / 2;
-		exynos3250_jpeg_try_downscale(ct, &scale_rect);
+		if (ct->out_q.w < 2 || ct->out_q.h < 2) {
+			/*
+			 * out_q is too small to derive a compose rectangle from.
+			 * A previously configured compose ratio can leave
+			 * scale_factor at 4 or 8 when a later JPEG header
+			 * reports a width or height of 0 or 1.  Cap the ratio
+			 * instead of handing the downscale helper a zero-sized
+			 * rectangle.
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
@@ -1703,6 +1717,15 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
 {
 	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
 
+	/*
+	 * r comes from userspace via VIDIOC_S_SELECTION or is an internally
+	 * derived rectangle from s5p_jpeg_s_fmt().  Reject a zero-sized
+	 * rectangle before dividing by it and before touching any context
+	 * state.
+	 */
+	if (!r->width || !r->height)
+		return -ERANGE;
+
 	w_ratio = ctx->out_q.w / r->width;
 	h_ratio = ctx->out_q.h / r->height;
 
-- 
2.53.0


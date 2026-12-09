Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782316;
	b=5sdmSG7nyExZV4/IHdsojP/78PLv8qFtHbUkQtiriTUSVbdtGo4yEr8XW7YB4rH7gppN
	 IQldRJ7DaC7BPg+lDcJV5NMFoGsP4kYprBFSFugisj8J1HZCKskc6/KgmbDPnNEy3exCy
	 ZjN5nCQnLmCup0FY+fG0vxBUFWf0OslHwweBAg0+jYcqPQhLE6jZLJkLWeiLbTGoDpDbk
	 mevp4WbTkESD3UPyr2cTOaKx0IsZHuGjxI6gojRd5vfrTG9lT97Rbe0Rhjdo884TDSay8
	 aDz45VZROEWQO3mUm1NoMf74vghZFx05pHKzrjfnYojbLtc+G/7WewkzraIqDhQL2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oy0Io6ljDm07bvsfEIz+bsijNwNqQSI/HXNVv2uj78Y=;
	b=l09oML/YD3/uc3l3IhfjdTxI7Xk35Ll9uHKaH6pF8KK1OoZUbNBghTDI3LyqllQKjPZJ
	 FgHcVnqnWWPy3i07f9Us+rHarg93x5tTCrqdKnKXaZxHcDHz/LU5lPTWZrY2UTw+a+oga
	 BxRYnvXUgCMw93B4mlJe11AtyxuzrSy/zt3iztTu6QVEeWLtdyq+NsWts7XUdajoXWF9Z
	 Hb9H7vPRtAyjYY93GXb21s1kce3L2Hb2HkQxPm8SJt+bRYvETA7QnpppnkG8Go0MdSAPD
	 g7m9Yh9oHXoME/PDGiJVS5KdG+P4KiO0RXIjS7zIKYxktn4F73mn+70mPVuVj8xIJJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KHDx5kDh;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAFB606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KHDx5kDh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oy
	0Io6ljDm07bvsfEIz+bsijNwNqQSI/HXNVv2uj78Y=; b=KHDx5kDhtKrLvJccsq
	jluC3fimOpaLuPOzIw0hO6N6WjMGLMzlAh/xZqPF0PtdVoczRoUhuR6qpghd7JbF
	+IlkD/wPWyLC7cgnLnj0zhOyeO+DfV0/eTAE1+s7inZEpufhvywwioiWNpKKH6XP
	99PQz7oSbFdqn9VwnE0UCXPeE=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v9TBuBhrkKaNNA--.21185S2;
	Wed, 09 Dec 2026 10:11:14 +0800 (CST)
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
Subject: [PATCH v5] drm/sti: avoid overflow and divide-by-zero in HQVDP scaling
Date: Wed,  9 Dec 2026 10:11:11 +0800
Message-ID: <20261209021111.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3v9TBuBhrkKaNNA--.21185S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr4kAr17Ww1UJF4kKw1rWFg_yoW5Kr1fpF
	s8CF4UCrZ5AF12y3s3Aa1xu3W5Ga1Sqay5uFy7uayxXw1SqFWvqrsxKrWaqFn7ArWFg34F
	qFn8KFs8uryjvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEfOz7UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QM-fWsYuMMOIwAA3J

sti_hqvdp_check_hw_scaling() computes

	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
	lfw /= max(src_w, dst_w) * mode->clock / 1000;
	inv_zy = DIV_ROUND_UP(src_h, dst_h);
	return inv_zy <= lfw;

All the operands are int, so the divisor is evaluated in 32-bit signed
arithmetic.  src_w/src_h and dst_w/dst_h come from the atomic plane
state, this helper runs before the MAX_WIDTH/MIN_WIDTH validation, and
drm_atomic_plane_check() only bounds the sizes from above.  A commit can
therefore reach this function with

  - dst_h == 0, which divides by zero in DIV_ROUND_UP();
  - a width of zero or less, which makes max(src_w, dst_w) zero;
  - a product of max(src_w, dst_w) and mode->clock above INT_MAX, which
    is undefined behaviour and wraps to a zero divisor when it lands in
    (-1000, 1000), as 2^30 * 148500 does.

Reject non-positive sizes up front, compute the divisor in 64-bit
arithmetic while keeping the original /1000 truncation, and compare
inv_zy <= budget / width_load as a multiplication protected by
check_mul_overflow(), so the function neither divides nor overflows.

Fixes: 4fdbc678fe4d ("drm: sti: add HQVDP plane")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20261206031426.18-1-shxzhaosr@163.com/
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v5:
 - Drop the zero divisor test: a zero width_load means an unlimited LFW
   and correctly passes, as pointed out by Sashiko and confirmed in
   review.  The multiplication comparison needs no protection against a
   zero divisor.
 - Keep the original /1000 truncation so that every input that did not
   overflow before is accepted or rejected exactly as before.
 - Guard the multiplication with check_mul_overflow() instead of relying
   on an upper bound of width_load, which is about 2^52 and can overflow
   u64 when multiplied by inv_zy.

 drivers/gpu/drm/sti/sti_hqvdp.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/sti/sti_hqvdp.c b/drivers/gpu/drm/sti/sti_hqvdp.c
index 360d213..ea9fb9a 100644
--- a/drivers/gpu/drm/sti/sti_hqvdp.c
+++ b/drivers/gpu/drm/sti/sti_hqvdp.c
@@ -11,6 +11,7 @@
 #include <linux/io.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/reset.h>
 #include <linux/seq_file.h>
 
@@ -737,15 +738,28 @@ static bool sti_hqvdp_check_hw_scaling(struct sti_hqvdp *hqvdp,
 				       int src_w, int src_h,
 				       int dst_w, int dst_h)
 {
-	unsigned long lfw;
+	u64 budget, width_load, scaled;
 	unsigned int inv_zy;
 
-	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
-	lfw /= max(src_w, dst_w) * mode->clock / 1000;
+	if (src_w <= 0 || dst_w <= 0 || dst_h <= 0)
+		return false;
+
+	/*
+	 * The original int expression max(src_w, dst_w) * mode->clock can
+	 * overflow (undefined behaviour) for a huge crtc_w and wrap to a zero
+	 * divisor.  Keep the same "/ 1000" truncation, but in 64 bits, and
+	 * compare by multiplication so no division by width_load is needed.
+	 * A zero width_load means an unlimited LFW, which correctly passes.
+	 */
+	width_load = div_u64(mul_u32_u32(max(src_w, dst_w), mode->clock), 1000);
+	budget = (u64)mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
 
 	inv_zy = DIV_ROUND_UP(src_h, dst_h);
 
-	return inv_zy <= lfw;
+	if (check_mul_overflow((u64)inv_zy, width_load, &scaled))
+		return false;
+
+	return scaled <= budget;
 }
 
 /**
-- 
2.53.0


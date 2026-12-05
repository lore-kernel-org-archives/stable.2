Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437287;
	b=jweJ/WlAtM3CyE56kElJsR1pkC8oWkA6LlHaxaPBbmJ69npKMVq3TEFUHRpymDDKFeEY
	 ImmrPmVxgbBlxRLaeM0A/ZWGuUCJv6Bx0AG17cH031vwABayMda0vsVdR2tmGRq+L9/aK
	 Gc0Yq7UXMAy1rgLhc0UKyGVmTulZpdcc3rbPUhCfNl3mCb+db35H7WO1lI17MAvuQchID
	 N47ToNmCOb/+/2jYJC3mQ0YOtkglBDAWONMpYgO5WzwzDSEV6EcImqIICbmoT2WI55VKh
	 MO4FADl4608jLmb8CTceIDiEjtoC40SEPbFyVtLxVIsZHmLM6AXMK4zftFuf6I7zBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437287;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=khTcOaW3mVrksg6kqn9/Z3+BY/1TpTFzsIP9raWn0gY=;
	b=MEg3tZRJ1t7o3D3QFHTSYijavFxc7E8m2vMxVa74n9ALkpaBP++jwDE5gvyk4DIQxObd
	 h9gMrI7Ei9xBQRcYZeYtMiGMnuuLFc3qFvEij941bGBWP265mE1qxSV+tZL1HAN3vL6KM
	 sVJJ9Hw+iS4RNhRA5/Q/Lrk3+tgFHYUwVAC6qvruXYSGtG+YAb4UqxvihwE0KqT8JwAvb
	 HOjDlaBRAj6FQNklkxufvou+yJl6XTqGSaI8Kz6xkAGQLpFqduZFqlAgZlIm0VGyn8RB0
	 V3GGdmcsqrO1+rKEHd1cwKPQTRmGmUIoRTatGHG9e7yDUbAVXqWCxGvo6q1d5UzJr8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HSxCQ43d;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C136606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 02:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C136606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HSxCQ43d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kh
	TcOaW3mVrksg6kqn9/Z3+BY/1TpTFzsIP9raWn0gY=; b=HSxCQ43doQLboYxwQd
	vEDy+L2yB1xbfL00RM5kAqF5Bod9GKDYcGQSTIiuNQe1VoYCEfBwiLAtwiWIVylO
	5C8B51RijPyWjsZVN9aHqdwRwRtyUaMd+dfn/+HUSYKzBxI/g2o7V7zRgClUCwF5
	LBh23N5SbF41DWOyz3iswLY3M=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wC3LqIGdRNrF+XIMA--.455S2;
	Sat, 05 Dec 2026 10:20:55 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Sandy Huang <hjc@rock-chips.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/rockchip: avoid division by zero in the scaler factor helpers
Date: Sat,  5 Dec 2026 10:20:53 +0800
Message-ID: <20261205022053.19-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wC3LqIGdRNrF+XIMA--.455S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWxZF1fXr4rGry8Jw15twb_yoW8CrWrpw
	s7CrWYyrWqkFWjvwsrXwn3ZrW5C3Z2kayakFnrAwnIgF1IqwsFgFW3Ka4FgrsIqF129F45
	ArZ0q34DCF42yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMWlvbUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7Qf9PGsTdQfL1AAA3+

scl_cal_scale2() is called unconditionally on the non-ext VOP path
(including when src == dst) and scl_cal_scale() on the scale-up/-down
path, both dividing by (dst - 1) where dst is the plane destination
size.  Two reachable cases hit a zero divisor:

 - dst == 1 is a legal one-pixel destination, so (dst - 1) is 0.  This
   is the extreme down-scale; saturate to 0xffff, the maximum 16-bit
   factor, like vop2_scale_factor() does for dst < 2.

 - scl_cal_scale2() also runs when src == dst.  The original formula then
   evaluates to 1 << 12, the fixed-point 1.0 factor for this register
   (scl_vop_cal_scale() uses 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT as the
   no-scale default).  Return that value explicitly so a 1x1 plane no
   longer computes 0 / 0.

Note the VOP2 driver encodes 1:1 differently (scale factor 0 together
with a separate SCALE_NONE mode register), so its "return 0" for
src == dst is not the value to use here; the non-ext VOP has no such mode
register and represents 1:1 with 1 << 12.

Fixes: 4c156c21c794 ("drm/rockchip: vop: support plane scale")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
index f04c973..785d28b 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
@@ -355,11 +355,17 @@ enum vop_pol {
 
 static inline uint16_t scl_cal_scale(int src, int dst, int shift)
 {
+	if (dst < 2)
+		return 0xffff;
 	return ((src * 2 - 3) << (shift - 1)) / (dst - 1);
 }
 
 static inline uint16_t scl_cal_scale2(int src, int dst)
 {
+	if (src == dst)
+		return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT;
+	if (dst < 2)
+		return 0xffff;
 	return ((src - 1) << 12) / (dst - 1);
 }
 
-- 
2.53.0


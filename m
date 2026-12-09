Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786620;
	b=nMvtq5x0MTjBHx6ujU+DfhZMcJKN/bYnvS45MT96Q8s4sKXz8LRTcKdDXscZkxgAjjns
	 bPNA/wRd6qe8TwvGBEQs6iog7HTJby4umU2447UcSzL3bpT0j5EXOpeCHfKTyGzfba9ZX
	 OyuSjlaCJuQlNITCW1J9yUI3aWSwUkPk6WDh6R7WakVmuT0TqyS2hWvq4e+Y5uJ0roG6h
	 eQH7uDR3ckXyKggjXs1BdIrHBPIIYVcatBAK9rS9CGIYK7H84JWEpRllv613XVRwmLf+U
	 Xmy6xmz9QSkNAnnVdoZoYfY8mNJQbxVsWiG9zbhSZ8rNyL3ES7NniIdA6yO0zLaxXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786620;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iE32vv/xwd+TlVZKb1MgS8ysIJvNiZOaF2NXL0TrCUQ=;
	b=mxA1T+nmIq9Jt5Cu4tm+Y6435GewLBAwL06HGb3kjyFDoHK1DCiVJzBlfQGdep4fH6kC
	 d3LAglKNJfM6bQkw5qdBxj/PFIrpW8cYr6LpkkqxGkVqkJFaiuPSfdfLbJsDPbNtNXCZi
	 Z2Yq/HAgmeNfy2E/FRT8BWxy7mSJ6J3QqTrQb5m94rAAwwkfmRWC/CiuqKkDBXXuzvEz3
	 CWkm+jdlBnTyvo7/lZsWiGIaVNrO5YCWJxXBu54lDVX3ao+70ZFjxkz1JPKDFacrFl87R
	 CLoUh5E4hAZ97gWVhbOBM84T5tX0pQ9D0Q3+74cSDy1lhhYthdSQW5xVgs//Mrt4lmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1FL4JOT;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4B5606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1FL4JOT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iE
	32vv/xwd+TlVZKb1MgS8ysIJvNiZOaF2NXL0TrCUQ=; b=H1FL4JOTx45ca4j3ya
	K5S0Wdk3RZfaGAkv1C5JkdmmzEZaOHxgJB0RtQ5mh+KmEp42XoA0MEsfw2LXORi9
	4T/P2F3NvVuZf6N6jsdJDZ+DFtrZm7xvXxgsOxEGqMXrnFtPl0QaF9HzWbB49ueQ
	jwiC6B0P9IDO1BgibVuSeU9YE=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZjiOyRhrPdp6Ng--.62185S2;
	Wed, 09 Dec 2026 11:22:55 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: linux-rockchip@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/rockchip: vop: avoid divide-by-zero and shift UB in scaler helpers
Date: Wed,  9 Dec 2026 11:22:52 +0800
Message-ID: <20261209032252.36-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wB3ZjiOyRhrPdp6Ng--.62185S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrykZrykArykCw1xJF1kZrb_yoW5Kr4kp3
	ykCrZ0yryqkF4jvws7C3W3Ar45uwnIyw42krn7tws7Zrsagan0kr12g3yFgrs0vr129F43
	trWDtF1DCFWjya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pitCzDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RF3tWsYyZGaNgAA35

scl_cal_scale() and scl_cal_scale2() divide by (dst - 1) without
validating dst, and shift a value that can be negative left without
validating src.  Both helpers are fed userspace-controlled plane sizes.

Divide by zero:

 - scl_cal_scale2() is called unconditionally on the non-ext VOP path,
   even when the plane is not scaled.  A plane with dst_w or dst_h == 1
   therefore divides by zero, and a 1x1 plane (src == dst == 1) computes
   0 / 0.

 - On the ext path, scl_cal_scale() divides by zero when a plane is
   scaled down to dst == 1.

Negative left shift:

 - scl_cal_scale() with src == 1 (a one-pixel source being scaled up)
   evaluates (2 * 1 - 3) << (shift - 1), i.e. -1 << 15.

 - scl_cal_scale2() with src == 0 evaluates (0 - 1) << 12.  This can
   happen on the chroma planes, where cbcr_src_w = src_w / hsub
   becomes 0 if a YUV plane with a one-pixel-wide source and hsub == 2
   reaches this code.

Both shifts are undefined behaviour and the truncated result is a
meaningless scale factor.  (scl_cal_scale2() with src == 1 is fine: it
evaluates to 0.)

Handle both sizes in the helpers:

 - In scl_cal_scale2(), return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT when
   src == dst.  This is the fixed-point 1.0 factor for this register, and
   the original formula already produces exactly this value
   ((n - 1) << 12) / (n - 1) for every src == dst >= 2.  The test must
   come before the dst < 2 test so that a 1x1 plane stays 1:1.

 - Saturate dst < 2 to 0xffff, the largest 16-bit factor, as
   vop2_scale_factor() does.  This is a saturation value rather than a
   real scale ratio: with a one-pixel destination the factor only
   affects the position of a single sample.

 - Return 0 for src < 2, as vop2_scale_factor() does, i.e. replicate the
   single source sample.

 - Do the shift on u32 and clamp the result to 16 bits.  The clamp is
   defensive: with the current atomic-check scaling limits the result
   stays below 0xffff.

Fixes: 4c156c21c794 ("drm/rockchip: vop: support plane scale")
Fixes: 1194fffbb102 ("drm/rockchip: vop: spilt scale regsters")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - add Fixes: tag for scl_cal_scale2() (Sashiko)
 - also handle src < 2 (negative left shift) in both helpers
 - do the shift in u32 and clamp the result to 16 bits
 - comment on why the src == dst test must come first in scl_cal_scale2()
 - v1: https://lore.kernel.org/all/20261205022053.19-1-shxzhaosr@163.com/

Compile-tested only (allmodconfig, W=1, rockchip_drm_vop.o and
rockchip_vop_reg.o rebuilt without new warnings).

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
index f04c973..679777f 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
@@ -355,12 +355,31 @@ enum vop_pol {
 
 static inline uint16_t scl_cal_scale(int src, int dst, int shift)
 {
-	return ((src * 2 - 3) << (shift - 1)) / (dst - 1);
+	u32 fac;
+
+	if (dst < 2)
+		return 0xffff;
+	if (src < 2)
+		return 0;
+
+	fac = ((u32)(src * 2 - 3) << (shift - 1)) / (dst - 1);
+	return fac > 0xffff ? 0xffff : fac;
 }
 
 static inline uint16_t scl_cal_scale2(int src, int dst)
 {
-	return ((src - 1) << 12) / (dst - 1);
+	u32 fac;
+
+	/* must precede the dst < 2 test: a 1x1 plane is a 1:1 scale */
+	if (src == dst)
+		return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT;
+	if (dst < 2)
+		return 0xffff;
+	if (src < 2)
+		return 0;
+
+	fac = ((u32)(src - 1) << 12) / (dst - 1);
+	return fac > 0xffff ? 0xffff : fac;
 }
 
 #define GET_SCL_FT_BILI_DN(src, dst)	scl_cal_scale(src, dst, 12)
-- 
2.53.0


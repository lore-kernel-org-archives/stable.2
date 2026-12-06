Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526874;
	b=WpHxIv2y7LafAvAtswgr9Z6MiKD0uvQsu6wV9EioPAH1XaRo23e2fCLTRV2plkApUMk1
	 wD6t4k6fDsgN9kBzkc6t58uXxxIwul9ai4D3devFQClZW50cUCBA8MwGFqmGkml8+IRiC
	 j4LVEB3kK7Spo/MecndCBMAlp0owCnkQYITsRfuU2f5/7XvScuo8U5PQs2g9dlTTCzgo/
	 y0u3j8HspEjnAWAyGTHsXmz15vn2K7bmHHk1JJTtppvlsf6q3tYsrghTuVCRwGjmFVImj
	 bcfHou7g1YldSjQwIVAgODAeWfp/jegloZinvy40u3r2lOb+euGXln9DlNjEJBqj6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526874;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mlTIqMXYwOP9/c8927Ils8X2K5q7k827BRbann/4mSc=;
	b=VEACTSGHZ//XDb/ArsMZQt8ztv2M+XOuVYBCU85GLp73miBL4cSUW+jhicolKSEowPIr
	 fyf+ULZZ1yj6qbY38oR33Q6Wf2vXse4nXqxCyWDU0KqyP+9+q/iJ3Oh4grPQubQi0wSuU
	 j8omEz3Ci3xZZNIi4XgfiNNUGIlNfzRo3ZOshTxtTc4NtGVqfuEDPkDEtQddoKyF3rGiF
	 7sEWw6hHZaMNqrpU2LIfz1vesrzBEFF6oAZYBNbWD30GWLao2qjosRM4JKS1jtMeskcD+
	 1Y6UE5u04HvCh8v0HkkmyxvkCGXLLhOnKe2V8LY5ZhUBCaTHJJ8emzMTOQZHHKNIUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="gqfiFnY/";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E72B606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 03:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E72B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gqfiFnY/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ml
	TIqMXYwOP9/c8927Ils8X2K5q7k827BRbann/4mSc=; b=gqfiFnY/Upqmziatm4
	WsQBUFaaDKF4IGC6j1CSX6K049A0H0Cnyz3OGX5jBIWZEnVk/6gz71J3YktPf+mF
	FBzKCmpKl6ScFcZhb7hMW+xpjBi/CNcHLCXHjMQSGPmZK4dudJDvWm10edNIBaTo
	af5jfJkezXD1cwfvBK6BLfMEM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAXQTX20hRr2LwiKQ--.59141S2;
	Sun, 06 Dec 2026 11:13:59 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/omapdrm: avoid zero output height for interlaced planes
Date: Sun,  6 Dec 2026 11:13:58 +0800
Message-ID: <20261206031358.80-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PigvCgAXQTX20hRr2LwiKQ--.59141S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrW8Cw45KFy3Ar17ZrWrZrb_yoW8XrWfpF
	Wjka1Du3ZrGF4IqrW7Z3ZYya45uwn3AayFgr17Cws7u3W5Z39xArWUJa9xZFykur4fKr4x
	XFsrt3sxZF1Skw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_FApDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RfREGsU0vfnUwAA3V

For an interlaced manager dispc_ovl_setup_common() halves out_height:

	if (ilace) {
		...
		out_height /= 2;
	}

A one-pixel tall destination (crtc_h == 1) is accepted by the atomic
check but halves to 0, and dispc_ovl_calc_scaling() then divides by
out_height:

	decim_y = DIV_ROUND_UP(DIV_ROUND_UP(height, out_height), maxvdownscale);

raising a divide error.  The earlier
`out_height == 0 ? height : out_height` sanitizer runs before the halving,
so it does not help.

Keep out_height at least 1 after the interlaced halving.

The interlace halving predates at least
commit 0c6921de3710 ("OMAPDSS: DISPC: pass pclk & lclk to calc_scaling")
and likely further; the true origin could not be determined at reasonable
cost, so this carries no Fixes: tag.

Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/omapdrm/dss/dispc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/dss/dispc.c b/drivers/gpu/drm/omapdrm/dss/dispc.c
index 2a23b4c..a5cf867 100644
--- a/drivers/gpu/drm/omapdrm/dss/dispc.c
+++ b/drivers/gpu/drm/omapdrm/dss/dispc.c
@@ -2624,6 +2624,9 @@ static int dispc_ovl_setup_common(struct dispc_device *dispc,
 				in_height /= 2;
 			pos_y /= 2;
 			out_height /= 2;
+			/* a 1-pixel tall interlaced plane halves to 0 */
+			if (!out_height)
+				out_height = 1;
 
 			DSSDBG("adjusting for ilace: height %d, pos_y %d, out_height %d\n",
 				in_height, pos_y, out_height);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375449;
	b=lqiJicppIdkgH8knXx8InuTeBw9xE9EPciqvil4HdoSovmnURPzOyHw5n6h2Vnyi4dyK
	 wAxg5H9i7s85gzxry2hiCUaYwRlo/h0pSi8iAxphAdkkjlcIERlNpz/JncgZ0VogrevCY
	 MIAwkZdrT1nUHHwoz8EGvPkK9GtzyC7Fc6P2VQqTpxo1hstqgx3zNz5V7Nh3GncgvEJLU
	 c0oLJCCLOp0GiVnszhjU6aVyOrM2b7Oc2mWeK2vP24c8mHDXryB8wJRyF7AwW/dxcTBeI
	 JLlaaHn7M5gG2WVGwUwtIQK1/mtyq6393qqZKWiQulG8hXyxkfpwpoLb5BVfE57SM7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375449;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=335AXvkv2yH2+Io4cUsmo6pwzFoUaLXTFkmBXYmZ41w=;
	b=PFI+vdgL8zRH1blJvRLSIltVkIIdUXzqfQMemXRztQTrDkMKabmmhSBU157OR2JOA4KN
	 YMnA0I1vpBN2RCC/+S1kGm6VdcFDb5wR75sKTraIQ4fIv10Gizl42EgUlk2B6l+F67CGq
	 iKo9QbNlLaIAIaz2PsL/qykoj8hvG83GWMBdkYPtzsz7rIK0Bv8CUr/KhaGeDdE8CkQ2U
	 QxVzH/6q8Fw1qwIDX3bsmq8QOyvK6VhAcjtQbVn81d+IUnXJcV4mKrgKKLAhWpKaWwAaP
	 FKKMN4rnlfTCZrtmQTHUdUaCVL4NudN5Sw8o1TG54mhg7g5KZpMNa80NLu8HX4zZqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M32XW1lR;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401AB606A322;
	Fri,  4 Dec 2026 09:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M32XW1lR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=33
	5AXvkv2yH2+Io4cUsmo6pwzFoUaLXTFkmBXYmZ41w=; b=M32XW1lRvgXjU3TUhP
	MmZCZGNg0DDWERkj+jPkRTmmiPIgzvDBjAqctyjVtnV0Pmn0ibLvgLZPjOiI7459
	QUYjgm5QZJ4O1OHFP2GCFS8Zhng/OS0snzAhI0J/tdVN/gfB20gPnD09cgyFPWVc
	zOjvRVi+N3YOoX1OQiiRKvh5A=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCX82tpgxJrGOEJMg--.34081S2;
	Fri, 04 Dec 2026 17:10:01 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: stable@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/omap: dsi: check IS_ERR() on syscon_node_to_regmap() in dsi_probe()
Date: Fri,  4 Dec 2026 17:09:58 +0800
Message-ID: <20261204090959.1768328-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wCX82tpgxJrGOEJMg--.34081S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urW8tr1xGw1kKry3CFyrtFb_yoW8GrWrpr
	WqkayUur1qyr4fKrySqasIya40yw17GFWS9F9rJwn7uFn8Jw15Wr13Wa4YqFZ5trWkGF4a
	yFsrAFWkXFyxZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jDa93UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QlaqmsSg2nS6AAA39

dsi_probe() stores the return value of syscon_node_to_regmap(np) into
dsi->syscon without checking IS_ERR(). If syscon_node_to_regmap() fails
(for example with -EPROBE_DEFER or -ENOMEM), probe succeeds with an
ERR_PTR stored in dsi->syscon.

When the DSI pads are later enabled, dsi_omap4_mux_pads() and
dsi_omap5_mux_pads() pass dsi->syscon directly to regmap_update_bits(),
dereferencing the ERR_PTR and crashing the kernel.

Check IS_ERR(dsi->syscon) and return PTR_ERR(dsi->syscon) on failure.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 9e1305d0d1fd ("drm: omapdrm: dsi: Handle pin muxing internally")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/omapdrm/dss/dsi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/dss/dsi.c b/drivers/gpu/drm/omapdrm/dss/dsi.c
index 838b34ea7..8ffe66620 100644
--- a/drivers/gpu/drm/omapdrm/dss/dsi.c
+++ b/drivers/gpu/drm/omapdrm/dss/dsi.c
@@ -4981,6 +4981,8 @@ static int dsi_probe(struct platform_device *pdev)
 
 		dsi->syscon = syscon_node_to_regmap(np);
 		of_node_put(np);
+		if (IS_ERR(dsi->syscon))
+			return PTR_ERR(dsi->syscon);
 	}
 
 	/* DSI VCs initialization */

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


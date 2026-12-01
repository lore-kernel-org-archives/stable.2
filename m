Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124170;
	b=GlKir9UdE56wxSHUwXw3sKb6DHQt4LF+iTvbFFDVgTDhZgSlFN10t0g+wIScEIV22zcy
	 gNQOxpdskYws7UzH1sqi/+HPCEbkYsKcgrU4/ZzbBU35Rm+qLg316a6TKr2YSP4/0GHzU
	 6pWygCHa8Xwe5Hq4c3l33veKacMxOpYog9LGI2Kde9ut3t1SqBriVLTvy8RuWdKNj6nxb
	 lW9JGcfY+q1fgm1aCqr1MjwzdFY8jh1tMx3DZ30AAQL3Y27ICShO5hQ7TCBvwfvFaq8UR
	 tP0YCO5iQiTS5BUxMBXeN2cAuTQhQkXWG3fcOqRAQCO6yNUh6PAWqR5DbS7STWSO7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
	b=TUvEcbZ2uBE65gNjqeY3Cjx9Vy/4ftF5qoT2bSEAq6hA72+fWqX1XhH6+YCReK3y/m0u
	 c0+xDXEEMXAs0yFdPW97z36tD+O2d6//Q4syaX3BvvnHGa50VJdE3qgPduq6cCsPBLay7
	 oeis9pPs5BVqTFDv2G4lOh36EjROZ9E8bz77Hi0ZFmBAksaUuEYmuoC6wqLyHP6c5N05m
	 2zCLrdwgmEMVIAOzM/zhgWqaloapr38O8TQSeu4of7jCbh3HFA76QDUqT1Jka/8cX5yPD
	 eAmHZeQmk92NUAnnpWaoR0P4mJzPL8qOpGxO/5hNuedYn7LqkH4qavZn+WQ0ZJi5TOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8U7ZgZd;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5227A606A33E
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5227A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8U7ZgZd
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so8461636b3a.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124169; x=1796728969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=f8U7ZgZdJ5ZIogmHiT7Vsfu375oQOz8hkoDWDfgWIoTMaX+lMDSOwXUFOuTbD7vO32
         T1Nlop3zcS8Q3vxixx0k9U6VkR1yhpx90Jw8rxV2vn3k83gntVepjhUqxIjZTQKM0LHN
         GftGDnAkdhilZpcEshRVph6IirUFFXiFID/+xJBXXpmK/SCgd+jpYfvoYsQgtsZYN+C9
         qQqJyk02vyUxqbe4tLt7366Z6ZaCwfOKJSOIkewn+bMBtJnC4lEBZ6c4R2mnl8V+ob7u
         6OQgh3r+ri47sjzOIw0s8ygZsAsnc0kXD0VbqqlzCysLWhOdjvtFx0KldVdkXK+nQ6N/
         wY0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124169; x=1796728969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=UPj8heK8g/lQB7wOBwTKK/Ovm8iok00Dwp3GhKEs2uJpELnK4wu1iBapR5tfd/uCSk
         wFCIXicoeFiAT0XrhhCgENHnvNE5fVmHUvTCAdki4/qRjX3Xuf9+dDH0jDJmDSzYHOef
         P+bEGYhX+PwZYjM10d/LEEro87lysZcG8ySM6AgxIbsVP//kRRQCfR4/qDpx7GmjZf1i
         r5XbCGv7uSuUAguVaKEb2lBdr9Ha+Rg1XcSzqMsgWdV7uwuR8v6CVR4tDfZjX2yNl+bm
         +dbcqUgq0kBSO4VR0MFkhKobGaSzVpacPI92zLiF3l3NWKQV/F6vf7g7f4HGoNBuofa1
         NvJg==
X-Forwarded-Encrypted: i=1; AL+hErG/+4O1ZlvNvRqhDoiOUzKXny12MNc84W6vwpExmUI0iimbkYnWFQ8KzPOrzth8YUCO10NOKak=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wY9DTscmiaBB1YJMwC30jxiPrxnR2Kd1WlPPzaGUIMOfhzaqm
	RgfvHXhci7Ego/s5oMRO5ysE8jEdyxN/vrq+9XIzSnD0Cn7xNMpVPjg=
X-Gm-Gg: AZFdTZcT9nvT+yOdyDQFy+6W2+SCOJCUdS1FjnffVqEXW0Ejt1ko/qMgT4p6LrXuCb/
	kb2lxDYGc+jgdXphsZyPTsHQse3QDeXOsH+HKPH/rDCp21LcArTZtYe470YgBp5ElNcc2geeX9x
	fs6EtDk6MfWIuHygqvYUudO/UeR1Y36mG7w+6xyjqtw0yx4xGOsMO/zgBDsUVVcpM+8u6A8CTzX
	KzFY22ozykt5dmoffE75YKqTFVzgAxF2h429eyt9XjhG3O744htAHCkoNts//sRLEsfbEijUAJm
	08+HXLhPujiduybNMQj5jM3XGT4ICgPD8XMtYmZJ3oiJREk8+GmQVt5Vz1YKyO8oDkmi6xRyTzi
	C2LPQZBuUnGa5w0cNewNpSe8MrxeKV2usUz17Nl228YYb5+ZmTs9fNtwL41TrCuvSEhaGCQbHnq
	VsPKBMbwFnyQZ0/b6Cq+SqLQROEGTWwHxW1KdYE7BIZRZCji9CbWUdDT/DVFXypNhEbWFUjjO9K
	D6IO95epaiuaW4R9TN0IzgnYhGtdW33lqF3fRTMEarSYGTORTwbKGRnMWgZ3XVcFOftBOkVIb28
	jOixyYf4I9qXrpPW43d1lNtAf+PpeTsg0enzyl3IaI8BH7FqCGn7ZIb0pwG95l7nTyjE
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr38855169b3a.51.1796124169415;
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285b60csm19739721b3a.9.2026.12.01.03.22.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: imx: Hold a device reference for main NoC QoS
Date: Tue,  1 Dec 2026 19:22:42 +0800
Message-ID: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
X-Mailer: git-send-email 2.50.1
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

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Tool use: Codex helped prepare the commit message and check the diff
against the interconnect tree.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {

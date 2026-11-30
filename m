Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020120;
	b=h5cWtTbCFUHn/HNOhpUhHGDMzVMw6nWNz6zalLvAYGSYNTViW5Ktq0oEg47/L9EE04ns
	 gT07LnmwxNY90a4/QSoXd4GWPcwu+rgoh098XCTOtIOC3qnfm+J72oKZTfP98HkCBQq54
	 wLB6i6ErGTyHQj0xdDZquiqRR5kTQYjbGERGe43FaVm022J+2dhvGMCjceZdv3x727EPL
	 uRZlsh5etfqOXstHD1NGe8B8Nn1w9lmmY1WYPdlencGeDlTWjA1jakRmeMpnoyUP5u9ha
	 y2LLdeLGDjMzES4ljBdV+04tf09mpSvLuxd5Pz8U/U1K1utAieo8Rj1J2gAa+LKKPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020120;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pTNqRB9ROqvj7RJCQobKPvLbwwA6Z/lOJFxrcQi6Vsk=;
	b=knMGaex3yfd0bQyJm7UbqD48UUWtZpO0XBAs2dFd1bkb5/sInqPJRcR2BozCxrY2Qw8a
	 lV7eCA3zE00lGKVVtAWMTEm8oOVnXRBk0fWTp2W/98BtCcrBccpFPMMG3LR1ixM+h6bDu
	 ypdqVeyLOAyioy5TFpBFGkDcYvQRKialvL0rDbDllHKfs2lTucqVy0H3Y995QhegaDt5V
	 13hPpr1MmaNLHhejIIMBekTJLbP1srAONAAd0C5pZi/3QM2w7u8WVA/XKJdH9WDTDqQ51
	 IrMvkc27s+lI76RNejkUi4o/ViMYXE4iXuPAXTIfZozguwai4avMMddJliKgcVJGv2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sBHD4+GY;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97B6606A31C;
	Mon, 30 Nov 2026 06:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97B6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sBHD4+GY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796020107; bh=pTNqRB9ROqvj7RJCQobKPvLbwwA6Z/lOJFxrcQi6Vsk=;
	h=From:To:Cc:Subject:Date;
	b=sBHD4+GYA/w1Qd1K2hEtNoq8ciIe4RMJ+ZMY/UPof6rpOPz7yLm3UmROI9PAA1PbY
	 8FgpqCDTXf4XL3ZVAUD7+tLa2ue4Own9Qu6PPhqnNrM0mbIR3rhyDk5edCGQwOGMzE
	 dU7ynX4F1NwVf3TM8mZQLlPJ4d07vCyUVP7YhMTI=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 717AAC43; Mon, 30 Nov 2026 14:28:23 +0800
X-QQ-mid: xmsmtpt1796020103ta7csyxbi
Message-ID: <tencent_86B07AD72DAA64FF2CB4325A9765543C0506@qq.com>
X-QQ-XMAILINFO: NAuAIaytDrXpMb3y5xLAjvZ06aMKYytNV4tqXaiJpE97wHD/j4VDXjHt7wxDBs
	 JIuwZQxv+IJrDfCWxwJkgi2mcbgAQPx8eeOwXB0mYgHBgHPdXYndsonMf1qOCv245d5uxzww7lXZ
	 v5fO/snThgLNUOY6AlYUcu1vVDjgxsAFThWdNKSDzuOGoCXeNtlybrEwQIT7JimGI8shCKQrhH4T
	 M2v9t5bPEVN8JAnGRYDA239L76kGKvIBFpo2Y5y8SawbvTlUdJAAghr6r4N0Ej7YFAk5Z2+CgzSQ
	 PyJamPNKAZXlrUROC9trnEId+MI4/M8I6lRztHs/pXiC/OfLIBuy3Iq4TmDnKGWVGJ9GW2xgOuQf
	 y/ZPLSCFwmVWmPCeau3fanlz5r5oyS9AnQcaeS20EzV4DV6OmcVIoABrRuGE5Iivy5ulgbC79czx
	 SXwjdKXWhJZVZzwYQ50kahBwNddyaLzDjXRvY9+zdvOcUKkrjbDn3fJXHECm5KYjS+POeFl0JfoX
	 Mt+E/raLoKDVkJyvRSDY+NgCcK5NdnC/BH1zlq0X9I8B9oVzQL34bXB599OrdcvnVOKuMOUqc8/R
	 u0jZ1lhSvoprP2ZXEO+BXhB631AI+WIhWEExgsY3LLoo0in5nyFXGmtzlJXPcnTydWERsFcUqTT6
	 QnjrZftEEFhDeoYWK+6u5tS6iu2dmljlAHObgxgpkAD3B1rKv3G2EQOY2hgnDrInOJ7dmLglyfNt
	 AGmcNCyhZGTTjNqQWMw4J9xRRo8QLA0S/EZgU0mFCR4Wk1oe2r7X/+03ctDKC7IHr/vYURy6ctPU
	 QLdIyFEpY+i1nim2mvxMYj7bjTw5uju/IxuJzRthpZaFFFRI2X0LHxiSaU/HhRXPXYxPF9aXqLj1
	 69SFkqMY5kFrT8M6hfB3WVeztOw9WVZBAI08MsYDzWTlzT82loHsWmkwOkbaez5gia7+eXZTVqpt
	 ALuY3pxOPdKWPplHTJNoueZ5Jxv5sraVV3y7XuCqM9UoRg4llpj/K1VPP7Rns9v23MdnWNnYU=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yuwei Chen <2522445001@qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: kirkwood: armada-370-db: fix device node leak in probe
Date: Mon, 30 Nov 2026 14:28:24 +0800
X-OQ-MSGID: <20261130062824.630-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

a370db_probe() takes four of_parse_phandle() references and never
calls of_node_put(). The marvell,audio-controller node is parsed once
and stored in every link's CPU and platform fields, so it is one
reference. Each marvell,audio-codec index is its own reference.

Register one devres action after each successful parse. A missing
phandle still stores NULL and probe continues. These actions are
added before devm_snd_soc_register_card(), so on unbind
snd_soc_unregister_card() runs before of_node_put().

Fixes: 74d04c3efbc4 ("sound: ASoC: add ASoC board driver for Armada 370 DB")
Fixes: cece5656901f ("ASoC: add S/PDIF support to Armada 370 DB ASoC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 sound/soc/kirkwood/armada-370-db.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/soc/kirkwood/armada-370-db.c b/sound/soc/kirkwood/armada-370-db.c
index 77a5f440364e..a60aa78d316e 100644
--- a/sound/soc/kirkwood/armada-370-db.c
+++ b/sound/soc/kirkwood/armada-370-db.c
@@ -102,9 +102,15 @@ static struct snd_soc_card a370db = {
 	.num_dapm_routes = ARRAY_SIZE(a370db_route),
 };
 
+static void a370db_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int a370db_probe(struct platform_device *pdev)
 {
 	struct snd_soc_card *card = &a370db;
+	int ret;
 
 	card->dev = &pdev->dev;
 
@@ -112,10 +118,22 @@ static int a370db_probe(struct platform_device *pdev)
 		of_parse_phandle(pdev->dev.of_node,
 				 "marvell,audio-controller", 0);
 	a370db_dai[0].platforms->of_node = a370db_dai[0].cpus->of_node;
+	if (a370db_dai[0].cpus->of_node) {
+		ret = devm_add_action_or_reset(&pdev->dev, a370db_of_node_put,
+					       a370db_dai[0].cpus->of_node);
+		if (ret)
+			return ret;
+	}
 
 	a370db_dai[0].codecs->of_node =
 		of_parse_phandle(pdev->dev.of_node,
 				 "marvell,audio-codec", 0);
+	if (a370db_dai[0].codecs->of_node) {
+		ret = devm_add_action_or_reset(&pdev->dev, a370db_of_node_put,
+					       a370db_dai[0].codecs->of_node);
+		if (ret)
+			return ret;
+	}
 
 	a370db_dai[1].cpus->of_node = a370db_dai[0].cpus->of_node;
 	a370db_dai[1].platforms->of_node = a370db_dai[0].cpus->of_node;
@@ -123,6 +141,12 @@ static int a370db_probe(struct platform_device *pdev)
 	a370db_dai[1].codecs->of_node =
 		of_parse_phandle(pdev->dev.of_node,
 				 "marvell,audio-codec", 1);
+	if (a370db_dai[1].codecs->of_node) {
+		ret = devm_add_action_or_reset(&pdev->dev, a370db_of_node_put,
+					       a370db_dai[1].codecs->of_node);
+		if (ret)
+			return ret;
+	}
 
 	a370db_dai[2].cpus->of_node = a370db_dai[0].cpus->of_node;
 	a370db_dai[2].platforms->of_node = a370db_dai[0].cpus->of_node;
@@ -130,6 +154,12 @@ static int a370db_probe(struct platform_device *pdev)
 	a370db_dai[2].codecs->of_node =
 		of_parse_phandle(pdev->dev.of_node,
 				 "marvell,audio-codec", 2);
+	if (a370db_dai[2].codecs->of_node) {
+		ret = devm_add_action_or_reset(&pdev->dev, a370db_of_node_put,
+					       a370db_dai[2].codecs->of_node);
+		if (ret)
+			return ret;
+	}
 
 	return devm_snd_soc_register_card(card->dev, card);
 }

base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
-- 
2.53.0.windows.2


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020255;
	b=ORO+LnrTovN6kmGHM49Ao626HFRHo+4CsubznfAx38G0KcCT78WVa83T7z904SO6s0qq
	 k/6G/EmtK2rJD2tya8CD62NKEAdWNQg0qz1jfy0ToYl+vT1wqoMCQC1r2/7lM31J45eqH
	 PUzWdxebm/1/iARKpzQY3mdbyN5hXYCD8q4ZpsebLKYjYADqReBaPp3qmoNSn9V67B5KN
	 uTOLEAV0EEJccSJJ809I0AA3bFrCWWI+Iq7rxcLwdz/Pf/zI4s1vmcGqCSCU147tWKsVL
	 SGR/elLx6aKfGDK3b3evKeZvTN0+Ur3UirzcONEbQtNc2ZQXWa9SwAqzLRtZC7xcO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020255;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E/n9xGCGUGk8UhxLkiQoWLYvf+k3wmIrA/iECmANpZE=;
	b=v+HR8LeaXb0k+QJC0eQV+uIO8ocx/8/3XQeJXrU24rEG/5GUsPgvEkTlPeUKo/QlSQXm
	 iRogcI3IQU/navAY/tK41VFlj3xhJHOAuzvZkZKhbNcFPBQVpypBlwTK82i2RQlhn9Otf
	 tEHNfqVhbkI+Ic2slJvaRSEesu/flZx+n113HpmavccqnMIFyGKK5+UtnSo6fBM46Iqew
	 FTc0ZWYhe9NRGAtXgDZI49MGxtKU0o6m6GttSEXo69rFwJkw9d9iX+pjvuz8Dl0pcRMyb
	 AK8ueeZ7FOQuQXxGir9CgdBKgfftdoMnDJ9f9gIvFSiRra6wyeIVkml8nIcOOTu6LPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jv360HAD;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E96C606A33B
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E96C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jv360HAD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796020248; bh=E/n9xGCGUGk8UhxLkiQoWLYvf+k3wmIrA/iECmANpZE=;
	h=From:To:Cc:Subject:Date;
	b=jv360HADkDpNE0AlxquOdNSSLr8q7DKN2+yMWwsgWOF7lQmHWwCGrOwvcKXtpEEeR
	 zUetwYSM7aJh8KQIbq2MKgengtaGVif1aU9f1y6MbX0EDRodXW6AFFuFDydgOYzRVh
	 c4G/RMf8zreehQFd1B0QGeTXhVMdiqSFMynPWtvo=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 7AC8FEAC; Mon, 30 Nov 2026 14:30:44 +0800
X-QQ-mid: xmsmtpt1796020244tmy8bd4dl
Message-ID: <tencent_55867AD52D9B24FAAC80724D9756142A8506@qq.com>
X-QQ-XMAILINFO: MeukCuWaRbQllprsC+r45/ThaO+C1AdkazR8kJyfpvEc4AFaJnwgIQw5jPGtIG
	 it5hXHCdVtZXGDa+H+jBr0DfQJaqJxDCI8kytgPrAvgbixcLxUBIAzKfRxDZm3VWBsWIDvIdRr9V
	 Xil2sr3pPzNmYBd+G105ksxot705Tn0CHja0AweaerL3NIfm5haOD99LfuLu1cCJV7mOhhnvL9dn
	 YkWwLWNZS/2vmcpnSJ5ZImaI3uWXqSu9s1XDI2USFXCjTe5bHo39PEyaA+rK5+CBSfFmvtGy7/eA
	 zccKDWj4lgfkwX35IaPaAAt/yAS0Qts9J+PC8TVHd7RwY17fZ1H8suKDp5fV80DjDtSuqRxovA1O
	 LQOAPCo9KniqRgk5r9CB18AAXOP5GnfY9Cl+bKsCafpfjYXwtYCddVGlKV0WQUM24WQDMwhle1Ue
	 InnXR1+0SmL1bQ9AtE80h8PrLB0+R8YvyaTXlfxt/5M3lz+MKHJl5+ttQnoX8AxqevKVuG2HYEXg
	 bw2NTT+EY2Rb4TGJy129Rd0AwS8qT7/YLUnJ79VpyydSnwE1QYbROWknsQDawrbrFb1nvPWNtiUG
	 RNw4CYhjG8xrLMev6VFEdIrbteDWrnXothxnCaQ4svEFka/zFM9nSeNfF0XIiQkXHmmKAupPksN9
	 mwCXdkD21RIW3eFoviEKhSNFOy2Og2GQLE6LpubPGVAMmeUsiuEJDNwc85il0Q/lW2hUhAZ5C0gF
	 +rH86EPqCrBZuMPO6jRq6dylb+mJfpBnkYMn5HSECHpH4DBkh60E6/+yjGhXXv9AplT1E/WeJev2
	 LONfvDZWjA3kFdm4Q7mFcywaIn/8phHmpt2Qt/FFxj6oTC8XHH3HUru9a+IauFPRVZLIgG1xmBcp
	 p9zkiHEx5RfgRBNPtRUEOxrv556biNfR38dpgcIKtZ5mjE2rDaYv6U4wsFlRBbCMAAYx1kwHx6Ov
	 TSyRAYYsR74iCT6qQZ6NsaovgQXAScGjUSnxGlJDfqKaAPQqGgU8en3PuLd8IJc7Vi+/1cvxDpD+
	 txRuz2KsZYeP62ey8n
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Yuwei Chen <2522445001@qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Garlic Tseng <garlic.tseng@mediatek.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: mediatek: mt2701-cs42448: fix device node leak in probe
Date: Mon, 30 Nov 2026 14:30:45 +0800
X-OQ-MSGID: <20261130063045.321-1-2522445001@qq.com>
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

mt2701_cs42448_machine_probe() takes three of_parse_phandle()
references, for "mediatek,platform", "mediatek,audio-codec" and
"mediatek,audio-codec-bt-mrg", and stores them in the DAI links. Later
failures in routing, GPIO lookup or card registration return with those
references still held, and the success path never drops them either.

Register a devres action for each parsed node. It runs when probe
fails and, on unbind, only after snd_soc_unregister_card().

Fixes: 1f458d53f76c ("ASoC: mediatek: Add mt2701-cs42448 driver and config option.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 sound/soc/mediatek/mt2701/mt2701-cs42448.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/soc/mediatek/mt2701/mt2701-cs42448.c b/sound/soc/mediatek/mt2701/mt2701-cs42448.c
index ff7a1bac848c..2490e764107b 100644
--- a/sound/soc/mediatek/mt2701/mt2701-cs42448.c
+++ b/sound/soc/mediatek/mt2701/mt2701-cs42448.c
@@ -313,6 +313,11 @@ static struct snd_soc_card mt2701_cs42448_soc_card = {
 	.num_dapm_widgets = ARRAY_SIZE(mt2701_cs42448_asoc_card_dapm_widgets),
 };
 
+static void mt2701_cs42448_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 {
 	struct snd_soc_card *card = &mt2701_cs42448_soc_card;
@@ -333,6 +338,10 @@ static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 		dev_err(dev, "Property 'platform' missing or invalid\n");
 		return -EINVAL;
 	}
+	ret = devm_add_action_or_reset(dev, mt2701_cs42448_of_node_put,
+				       platform_node);
+	if (ret)
+		return ret;
 	for_each_card_prelinks(card, i, dai_link) {
 		if (dai_link->platforms->name)
 			continue;
@@ -348,6 +357,10 @@ static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 			"Property 'audio-codec' missing or invalid\n");
 		return -EINVAL;
 	}
+	ret = devm_add_action_or_reset(dev, mt2701_cs42448_of_node_put,
+				       codec_node);
+	if (ret)
+		return ret;
 	for_each_card_prelinks(card, i, dai_link) {
 		if (dai_link->codecs->name)
 			continue;
@@ -361,6 +374,10 @@ static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 			"Property 'audio-codec-bt-mrg' missing or invalid\n");
 		return -EINVAL;
 	}
+	ret = devm_add_action_or_reset(dev, mt2701_cs42448_of_node_put,
+				       codec_node_bt_mrg);
+	if (ret)
+		return ret;
 	mt2701_cs42448_dai_links[DAI_LINK_BE_MRG_BT].codecs->of_node
 							= codec_node_bt_mrg;
 
base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
-- 
2.53.0.windows.2


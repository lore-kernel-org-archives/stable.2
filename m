Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058742;
	b=ycVFXy4IMZMmQ5YVgXVOjiZRgXtB1aYVq2fzsv2WeQFsGcJVoiWuUvUoN/MI0wFQ+pGy
	 SDNHcwf1j4fQjJ+RCncsc8p+bagtS9Z5vE6xzIo4vV9hJrydJvYzdnAJaLsgv00Fp5arq
	 Tp+WxFuz4cziCJeh1a3dHaMqshacZZRILZRSKxDOce2hwL8I6H/n2vJsR/5o/0u3H6ncj
	 87OybEuMW8dGOfSdVLgg2A/BRWkRBf9UtnvwqfPVy+y5lle+IyEig6gJXlwidXdXrxNfE
	 yVo0lAyXG9clEJyRU2Wkqq4LHJGRgyEFjphxyaXbiRSSH2Lek6bmpBWxGaNJwDPR1oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058742;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fwIV50CKZAqIlGxuRbGyk1tVL6B/OomxNclO4iuGbhs=;
	b=krZLa7WSboVFXi/N34va9ahtN3awA0ZCqlech1EtaSCwfu63XmBJ92WMUlQQAyccJaV+
	 G4T/Y2JD9ULlYYREiz6Hmc4CWh96ceCqxWZmeC/b+8uswB81NEQO/IbvrnJm+H2pLQB5B
	 77SSpsSMhmlSVdG9Dp4rGU+AskQF7Re8OyGwqOVzV3Lyyx2T8E5tFykpQk6hFk0ddwotA
	 qvrcm6OarNBxrJmXOqR9mK3IeWb/suZXa9GlNhgWsmbYUamR02RrIM/RUsMudN1DaGtbi
	 0EXf06Jo4A66jO15Cc2Eadu8w+1vGzNMXID7PsFGiml12/PWqAcYxE1Yl/+efhIJ2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gHPrPtML;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE9606A31C;
	Mon, 30 Nov 2026 17:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCE9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gHPrPtML
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796058732; bh=fwIV50CKZAqIlGxuRbGyk1tVL6B/OomxNclO4iuGbhs=;
	h=From:To:Cc:Subject:Date;
	b=gHPrPtMLQyAk6wZ1p2kjrb/v/32MGHHO8COumQqDYIszlm+XTIDexSenPQtoPStVo
	 GALAyea/7W2lE9fDZX0XrAHyV3xZmIKitsnKbQFM8XooZUqj9DND8+vh8AGw+3FEF/
	 KgFSabbkXn5c3tpPrP9mA2LnGUe4deRdH8xJaWbs=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 30984655; Tue, 01 Dec 2026 01:12:09 +0800
X-QQ-mid: xmsmtpt1796058729tpeevlkea
Message-ID: <tencent_D3981478EA93B70D92D9B37ACACD5DB75108@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GpeN3nK4Tmd4im0xrsOggxjhl8iZD1SM6Hgjh+LNdPqappEoXdE
	 yfkQQgmWXqNVPRdryIdLN/eIdMIjkmkkdMU8PLvYD1f06OOdIEBmmtEAEsjuyDQAiq+RlxqAo6rm
	 B+MNCkToW1z3RhT4Gw/EQ/hASgUuLFGUaT3TfhUDEDJYiSuu7BRX1GvkGtXwbeeng/6pEqEnPHBf
	 EaTYu6tA2iI8TgXiiPGAV+1nKkc7ZP1/Au3NAES6LCbJo0qQ7kPGSXbV1Ld5KvnKj0qhd2AP3QC1
	 mFriWf6MQpkeKCXyelLMA8QSCB1CcCcvrI5xsxk/QD3kZImlF0cCW8wp80s9emcdgc/86CZs5SBo
	 tcM/luET2dDIHbWwRDYhiYqdXLvMvax+Jns3mcKnQN/xFPfEjxG2dfXmpZb7KQf+Kc0emh4FRclA
	 m/fwvOXookvNo+MWMO+D/n3A76NvNQXikJtwn0erAsRwNZhfAkxM4Co+a0CweBa97Eetp1Um10Ql
	 oORL/7ZNpOwDXjKi7gPyQSQoptsfjuMZlhe1p7adnWKAdHOeGGMaTACuL8bekx0Wnj3TlwfxJE+q
	 ciHqmC6WjCjX3lKJg+XeECGIugJROVRUXFE+Mz4Zn/+FtfgYElWs3sF9zk2uKVXBK/K2sDhqV4EJ
	 hWoNMQBRcLgMLixMkdxVucJulNlBhwT/uRzZGxMa47/BCWhsdnNchKjBZPUuyHAqZFHv8EuqOcyb
	 sWG5KcJp+qzdk9M6/jho2RqoEKKGCcw2cCAyksTTcdmJrMOfJcG36p5j55wCFzRuaB4udx/CPIgP
	 gJzUxj1WBImaJL/RqjTADxD694cs9Nzn1x681OEHH1NM0qX8gy1DNl8T9KFe0izKZnqC3hwJxA2r
	 hb3R8xvwcEji0BsecSMQhpsEFOA/Ppmo3QrtkwIYG1a24XosIJqlByzyoTjMZZrPj3HWQFg572Jg
	 +gG2pXyujZnvkCBlc9VQkxW1GInJ/ksrmS1XtCQBTgdClQn/m4H/coYoAgOoSkkCtifphpgsBej1
	 C9kJIwkhBdcxSouRRr
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yuwei Chen <2522445001@qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Padmavathi Venna <padma.v@samsung.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: samsung: smdk_wm8994: fix device node leak in probe
Date: Tue,  1 Dec 2026 01:12:09 +0800
X-OQ-MSGID: <20261130171209.1034-1-2522445001@qq.com>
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

On device tree, smdk_audio_probe() takes one of_parse_phandle()
reference for "samsung,i2s-controller" and stores that same pointer in
both the CPU and platform components. A failed card registration only
printed the error. The non-DT path does not parse a phandle and is
unchanged.

Release that one reference on probe failure and on unbind.

Fixes: 28a480583361 ("ASoC: SMDK: WM8994: Add device tree support for machine file")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 sound/soc/samsung/smdk_wm8994.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/sound/soc/samsung/smdk_wm8994.c b/sound/soc/samsung/smdk_wm8994.c
index 911f56b12f0a..a8cf07313d24 100644
--- a/sound/soc/samsung/smdk_wm8994.c
+++ b/sound/soc/samsung/smdk_wm8994.c
@@ -132,6 +132,11 @@ static const struct of_device_id samsung_wm8994_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, samsung_wm8994_of_match);
 
+static void smdk_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int smdk_audio_probe(struct platform_device *pdev)
 {
 	int ret;
@@ -141,18 +146,25 @@ static int smdk_audio_probe(struct platform_device *pdev)
 	card->dev = &pdev->dev;
 
 	if (np) {
+		struct device_node *cpu_np;
+
 		smdk_dai[0].cpus->dai_name = NULL;
-		smdk_dai[0].cpus->of_node = of_parse_phandle(np,
-				"samsung,i2s-controller", 0);
-		if (!smdk_dai[0].cpus->of_node) {
+		cpu_np = of_parse_phandle(np, "samsung,i2s-controller", 0);
+		if (!cpu_np) {
 			dev_err(&pdev->dev,
 			   "Property 'samsung,i2s-controller' missing or invalid\n");
-			ret = -EINVAL;
-			return ret;
+			return -EINVAL;
 		}
 
+		/* cpu and platform share this one reference. */
+		ret = devm_add_action_or_reset(&pdev->dev, smdk_of_node_put,
+					       cpu_np);
+		if (ret)
+			return ret;
+
+		smdk_dai[0].cpus->of_node = cpu_np;
 		smdk_dai[0].platforms->name = NULL;
-		smdk_dai[0].platforms->of_node = smdk_dai[0].cpus->of_node;
+		smdk_dai[0].platforms->of_node = cpu_np;
 	}
 
 	ret = devm_snd_soc_register_card(&pdev->dev, card);

base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
-- 
2.53.0.windows.2


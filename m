Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334051;
	b=EqeLYIUZ49jagejyweR3ssJ/9ph4LVaCkdha8pnTS6wdjRd/gMnhNKX8fZwwpGHNgyzu
	 oz9TAekn0ZbpjXcsX37hNpEBQgIJZK7RlFSPrXksT1i5D+0ggdwNkX2Rei6d0by2Yl8Lg
	 v6HrkfQymYLuYhAfyv2vd7noN2Sm/SEtFywocinkPlLK73rFPyjODw08q+nFrqoHZGjBo
	 pUwvZAgF7hLXfFicqCHiClw9HVkOa1Dyz19/Ls1G/RaC7NXDKdFPifw5Ef3zAG8M6IXlu
	 QcU6l7/d29mwEYkBCU1jz0oiqImouWBeNbeDWGfcukvxjEMwThDlZd4Q7vJxpb4n+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334051;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TVfbkkqGL3Q2R4PKBSLZitPZVtAD9h2fO0BpPfJnb+I=;
	b=vqEmTgrYoK5n6CnZX1mwjyligl+JfkAoocbZKhr+u7hFNVsv6K6tEifQ0gYZxcdZZ6yk
	 WvFArH7ySVNKrj288nrCqdQGJxfGKu+yFl33RAhwr+ohuq2PU9EmjVWZVokSmq0HP8GgR
	 L9KEeAPhU+KsVH67ruTH402y0N4AWn+7WtAFvtD6xVVysrNC9KU3T/Wjxn+ml/mzAz1+0
	 EtAcSDndV1ZHtF9NFhglh6/R5ast85dPFKkNuNFHsrfsx8nSnWwY82nImbmRr1UvD0Tks
	 Bh6ugSYiAnMaX1CFc5hCSRNbDikFIwQOXUwKsCdQeZTMKGGjzWk693N9fc1YW3HiMMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=a1oNHMlg;
	arc=none smtp.remote-ip=203.205.221.240
Received: from out203-205-221-240.mail.qq.com (out203-205-221-240.mail.qq.com [203.205.221.240])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF02606A31D;
	Tue, 15 Dec 2026 11:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=a1oNHMlg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797334020;
	bh=TVfbkkqGL3Q2R4PKBSLZitPZVtAD9h2fO0BpPfJnb+I=;
	h=From:To:Cc:Subject:Date;
	b=a1oNHMlgXz+QvWZoyHjh5w5Rp75PEA34PZBtFnSWeEj/EbVz/i6GfV5ZBHx0b06YW
	 1A0Gh0iyOcEJ7r3BY4Xd3l1sOUBMqp7qaNMspmAUjPy1O+Nu2fg3Aw7+hb1ERqGHiM
	 UBu/DZa1niyNytBR2JMx37WWTgNqYmhjPHvORaIE=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 6B8B82CA; Tue, 15 Dec 2026 19:26:56 +0800
X-QQ-mid: xmsmtpt1797334016tk2ivoe0e
Message-ID: <tencent_C609B6078F489CCC0F13E435189C8E89A806@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4Ag5rsWAg9kMnML5w4I68gkuEXaUNsVq0McjKXTZ6tJKQ17zzA7K3
	 QtOph6cPzbhcTlRRhqfldXtvRifudBaISZM87GONvFGi5iJu/KzK8Tnls0NwLyMurGp/UXv2wm8Q
	 fZh/5/fg9KbSdsOVOew5dEiort1soEsBCyQTRTOcXd0tHzXDjwbgtoeyeCt6J/XmahkubTP8mA+O
	 quDXVaPdI27+zhk1RJzM8U2/KrdJ37FhKRnZf0W2EjTvOpSV1ARLvMZeeod+mzgPgctKW4Ir55AN
	 OSNi3fKt0uM1P/7IxDOWrb0Xc3aSO6MDoEprlgMX8EfS++lcHO+PxM6vSD0DXUzSOql9ZlQP0lYY
	 5GCSSsxrV/F2H7tZAymZVzsnwlHarG6zlPkxNTqpt6c2ZzrdMQldqapxDO3zs8QXXi8wKG1WNuDs
	 /H251UygFGliSadY33mo8KqBbK5xmuJCwZumLatVBLywOjoVoCLEP9+kk8bH8hWw9o/GYHnc4Qwp
	 adyOZnirMtc0Gwn6DW4YDQtnG3ceQCdzPf41Ambn0LF0rz4GMNcpUOHTRz9+aJj/5YlYRVt0F46v
	 62mgKbfD/MwTkZT/GPDWTSOFjDLDDjlhihQZUEzlC81fWlz1sFQ2gYHPwkIWKEt/yPJNS74UNbMT
	 7Akfzv/g7hNHJ16IOc0WEC0sFgygFonK7iwxoSWitbl+vJKckSSE8LFsx5M+RzJVggRbhSQ48dS9
	 Vcx4qNefNhrMuBtkNtahhl11j9pjL7GoWSd5v0es4w4denPZqietsObAa7uC5LGvY2ExCCM2ykmk
	 IJDlMv/yv2KG80hhpxYXctZg4fWkpCP4nfJn4366DdaVtJ8HZBeNK9wNYsIyN7xyokiUD2UCpDad
	 76RP0jFzLsZd/TTF8ZgXWyblr2ZZNnt+RSC8GdurzPA9saRJDuP9Cy0LMSv9PGIgoTNwmi5jrFxJ
	 YR1/7wlVWSyr9AmK9+JhRC0gMpVuP0AHKYjfDOF52FhpcKpOCgNPAEUM7B0ZY/nZCOHtAarZAXQE
	 Vx9fRVI+siVXK+mwnse7f/SwdEYppHIvCVJS2n5L/rl6XB2hIcBm4r/hd2PZ8LZ6DS6/hRx/0ES2
	 Q58oAVjYK1qNTxZQVMkYeOqWnYL94K2TLXKaSjvaNTvuowYSxsMyAL/HDp7Q==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 RESEND] ASoC: amd: yc: free the parent IRQ before removing children
Date: Tue, 15 Dec 2026 11:26:53 +0000
X-OQ-MSGID: <20261215112653.2728536-1-chenglingfei@foxmail.com>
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

snd_acp6x_remove() unregisters the PDM child devices before
acp6x_deinit() disables the interrupt sources, and the managed IRQ is
released only later by devres_release_all(). An IRQ in that window
reaches acp6x_irq_handler(), which reads the child drvdata through
adata->pdev[0] as the teardown frees the data and clears the drvdata.

Request the IRQ with request_irq() instead of devm_request_irq() and
release it with free_irq() in remove before unregistering the children.
acp6x_disable_interrupts() turns the enables off before clearing the
status and reads the status back, so the posted writes have reached the
device when free_irq() detaches the handler. Clearing the status after
the enables are off removes any PDM bit latched while the DMA was still
active, and free_irq() waits for in-flight handlers, so the teardown
cannot race with a handler. acp6x_deinit() only polls MMIO and does not
need the IRQ.

Fixes: cc0deaa2dc7300bb33e44e52cde0b6947a5d3a5d ("ASoC: amd: add acp6x irq handler")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

Changes in v2
- Use request_irq() and free_irq(), as suggested by Mark Brown.
- Mask interrupt sources before clearing the status and read back
  the status register to flush posted MMIO writes.

v1: https://lore.kernel.org/r/tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index baf2bae..59b81ad 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -76,10 +76,11 @@ static void acp6x_enable_interrupts(void __iomem *acp_base)
 
 static void acp6x_disable_interrupts(void __iomem *acp_base)
 {
+	acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_ENB);
+	acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_CNTL);
 	acp6x_writel(ACP_EXT_INTR_STAT_CLEAR_MASK, acp_base +
 		     ACP_EXTERNAL_INTR_STAT);
-	acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_CNTL);
-	acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_ENB);
+	acp6x_readl(acp_base + ACP_EXTERNAL_INTR_STAT);
 }
 
 static int acp6x_init(void __iomem *acp_base)
@@ -260,8 +261,8 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		}
 		break;
 	}
-	ret = devm_request_irq(&pci->dev, pci->irq, acp6x_irq_handler,
-			       irqflags, "ACP_PCI_IRQ", adata);
+	ret = request_irq(pci->irq, acp6x_irq_handler, irqflags,
+			  "ACP_PCI_IRQ", adata);
 	if (ret) {
 		dev_err(&pci->dev, "ACP PCI IRQ request failed\n");
 		goto unregister_devs;
@@ -355,6 +356,8 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;
 
 	adata = pci_get_drvdata(pci);
+	acp6x_disable_interrupts(adata->acp6x_base);
+	free_irq(pci->irq, adata);
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);


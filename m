Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321279;
	b=HzHn0ZNQDl+f+swjlj9YJXUdriBWw/4JO8j4VgUPxcvf3SvI4EBshQiTQjHiWkE42eWo
	 Ed/cgWwh18jKuAoKsoadJWPvg7ZlEx6Qp0tNJaB1Gkbj61jMWBr1zVlh/nFwUgiMqSbZa
	 1BGCvZDQsgqgyTyvSEDxRN9uJphQGSpPkWM+N1CdFAHh4BUCAAmlGNF6XspY1iVB2ucja
	 RTxdz9oeb4hYb2LlrTqLRGFiz1qxB/OueEvx5gF5nEToTeuqA71o0dLG2i5UtRjIpyfIT
	 7k7Urx7YcdPKWfOKoqjNxtvJzAs+A0IO/3FQ3vY8SbM0+su5WoI70e/RFyycoswvoXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321279;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TVfbkkqGL3Q2R4PKBSLZitPZVtAD9h2fO0BpPfJnb+I=;
	b=gUAUyo1xXWhCDu5jL1f5h39GPHNk450CTNFDEjX69j5JX8dTSnR7d7CdeUCCM7mIcmSO
	 sHIUHbI5rjN6elshH4U/0ZoBp1JzKZHytzo9vVW32RduXSamWqkJsH+IAkCN+wKRFMK9O
	 6iScKUkHOSg+cn7mgZbz9uIFNh7JDKTtn3Il/dX/GjP3QRzv6frMbMg0tf8BmMVRW7FYW
	 6AUAj6e8luHog1JnTl2l9OW1IulWFMAcceqSrBkoiOBdoTZ1YtQuLBGM3y9Om3fsZuoxU
	 8cRmj7fDIO00escXC5TUgUetJb0V6DGksWbB2m2nK5WhHLB8pwtC3sNPqfkjjUr268w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VsY54rKl;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57616606A338;
	Tue, 15 Dec 2026 07:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57616606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VsY54rKl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797321273;
	bh=TVfbkkqGL3Q2R4PKBSLZitPZVtAD9h2fO0BpPfJnb+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VsY54rKlyrw76+R2ZdGN7/Wu7kFGsMZzxk5hz9cSCa+/ZcuxRSOiGCvCNLAvTB4m1
	 5HJV+qlnEbXGHuNabUyGi1svFiYoZCmI3bJCwdFhpDlgxSwaQeyH3C3ZRmgjHMs32v
	 c8IXVs0gOCtucwMycZdQULMf5/UlU7k1VtESLUas=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D9EA3C25; Tue, 15 Dec 2026 15:54:30 +0800
X-QQ-mid: xmsmtpt1797321270tavabc3wn
Message-ID: <tencent_D78047358EF06709B2112C4E8744540AFB05@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJBLQ0tRJQeJWxs8j2H6Lf6Y80JcW+d6e4LKYZizn4P+KDd53IKw
	 ZxwFJOGEbFY/y/FPVucWSCDOyr+mW3j+SWgF0bxCFVk7KAIUB5h2IyJGsRhRLj3a67giuqpgsIpH
	 Ju03Of2ozub1wMA50WK6ITJVRLPzv2QqPHbgdwxnRT4xzX3idy75ebq7skjlrBsaQ0i5PqbiD4/X
	 1HlVEX0U2Lhy/ZiZN0PZ5e2E3GnHCdHa8yLYGzwS6rVBTlHwE2HriWuppZqMrjTrTA2116xN6AHc
	 mZmzqrkwnEuINpBj+vDDZO2yncG+/TbZBdCSpDUl/g8ysNqAk+/F8OTAsAIsvrav6UrXDACi3R4o
	 bsFLs9Olzxy15INusaf7SnIRy//IYSYcTrztX+jTXefDZ8HUUvUxr73f/qVLOUx7rILE0gkhph8d
	 ThyV2WecqVAEsaxZA0lQ0xerLMxFLvCX2R1vhfwKmh6ZhWHYuzcVFXT7GEhly+cwnIOMkmF2VP73
	 1jb6WBv1eCa1Vf7F0n5hTh+Om07/TotH+KjDGOFAtQj2T/uJTLsfnDZspmo8i/TCANlWokmb2srv
	 Xu2/KW0E+Idu0om/J55F9OXUcKcO+coScNM1IdlMY3YzbUMSij+qRnUImfS/q9VBWcyxXky+CIQG
	 00FUAPGE3n0FcO43jD+4u+15t0Vh50oD1CmVC582T+rJXkClSc/o/KExnUeYivP3UPAaVGwda6Gw
	 Y87g2wcAUa2UNZ4QAdc+9awzdzFvz7bhRXxD68///2ou67r4SY7ZqJ1Vf5IEha8gMseW8CcWH1pq
	 nZSjw013lQvIQkV3NQkmfnMTo4vbBXr5vOyUEkjsxAAWuZo8JbOekEc85Uhd5ZrXmVMUBFmrZIuF
	 9CxP+0Oh/O1x5trY0LbBD+ADFNt5tEqi8H+fgD/a/Pk24IYqQPCiSrx8Oe/suno3wTxndntni0If
	 ccEgBNYuIA/wc1EC0jmIJNEtD8hyIykGzn1zC1Rq785n6XDUaXMi/6e6/QBMmq3nBPmdszK+sK1a
	 rc9yy+gtfEd4O+h1cJ/OIhqpOlVMk/SVeRvlJDnFri+T8UbX24ARRfuqIS/xqyuoFcZJDipuAg5y
	 lWW6yEMblUDywgs08jgWNqsCadeuuQWnj5Gy3L
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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
Subject: [PATCH v2] ASoC: amd: yc: free the parent IRQ before removing children
Date: Tue, 15 Dec 2026 07:54:27 +0000
X-OQ-MSGID: <20261215075427.2500218-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179727106616.34690.17902930593799479153.b4-review@b4>
References: <179727106616.34690.17902930593799479153.b4-review@b4>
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


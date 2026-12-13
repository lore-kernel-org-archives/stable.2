Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157779;
	b=JwBbul5ugr9uhmA/qGsFsHIccs0z5cxDnFCHVfQnxivyzwXpXxZNSC36dJMf08wmrM84
	 uZsSOPBDipmwGRmE9NFIqhaSGDlKOo7Zvo9iDSS7Wg1DakqduzTRQFznzj/d1D/06VZc9
	 JQ8TFaJexEREQOQvGIPlPlSOL1lvBqr/6786QtlcR65On4xNBc4yoNNLodDyJfML68Ao5
	 3R1uVpZkYnfk+VT4j+ZuUqDnjIxSrQWNE7WOec0p6cbzhpcphKe/SiqfYNMYfVEftfTiW
	 C9mPp2HysHP9L/HsUhbuqa910jHPa20GncKWjKRDNMpZfnNFrI08w2Du6WqwByLraJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157779;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SmA5oX6YrUOOJkceHNPZAeXmYedUF2xP8nx5Y8NY0NU=;
	b=wYW2KAK3EkVYmauHOd4cL6zMTg2z+g0YLzu2IkxkWqHhjvXGfpVQeR1OPoRO8MVt3AH2
	 Qoq5iEMP+O2vG47WApdeQ7QGbWmgCwXolfvYOBaxX4XWDMJmlqSVVQoiOAGbfr2XLNUx1
	 8utpqQShUrj02L+/IjYBEC0AWcVy1NKh0onEktF4/CvBfa63u7jGLfsoJfMdxCkLk63Co
	 N/pm0+lJjxzLIeiKzqcCg6Z8pZQchxOGYEE2YzAwhCwIwxgd5VRKUUF3BYBf0fHy9DDnF
	 MxlldM5Mt2fHGDzmeXcpEjY729eXg5RIVbcdg9CJrZrmzMoyBW8WdqxqGhxrXmgC/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=NjbwZ7KO;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3541A606A31D;
	Sun, 13 Dec 2026 10:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3541A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=NjbwZ7KO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797157768;
	bh=SmA5oX6YrUOOJkceHNPZAeXmYedUF2xP8nx5Y8NY0NU=;
	h=From:To:Cc:Subject:Date;
	b=NjbwZ7KO/VTBEJi34lVHVjDCGSq6ircwiUQdUrKFAhQdAoGYuss6hN+7DQycZGCDh
	 Z+aYjcWr0Z2EpcFkUp6hrqGhRGOuberRGPCsEebE45409Q0Zy+6MB8Xhgjq+r6PnUE
	 GUdaet3MalN+/XgXWVS/8hYR7mul82Vfthuhg5L8=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 75987C46; Sun, 13 Dec 2026 18:29:25 +0800
X-QQ-mid: xmsmtpt1797157765tnz2c3wyg
Message-ID: <tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06iCfJ5SJtgpSvSryY3yERDOsbXs+QuqOSQ95O2MHDc1Nn41/ja8o
	 N8dWlRoqszQvUSfoi0Xf8aAk2vFuc9GeY0uAZRR/oZDrtS2z00spwhqjFIkoPaZrX24U9Y9gzToa
	 DRsvb63I0lomlHht8OwukrGLJfuJqHiwAKzdrSD/KcEXxOmQTwsqR+RQRxPX0cTDYei4jxcKOVbk
	 oQUdtmXumwCwQ1EPFNYV3TVPJtLkFZ7S7gPeKIqQCR323RZ/a/3xShQdfd5tSD6p+GcI/2oyY/cd
	 IYi+Gqx1xJyXFXmSbsdyOK58r89s7PiOMqVzL/DyiplGixCv8KUzcUxXy9+tiqoGUSDZ63gXcSKC
	 TP1kZtvYJ9avqbl8mQl4b9KuRifcerI9k9UgEwHtyVaVug/iUHTK9enHBoWAclio5pGzRpFYck1X
	 6T3DIgEcx6NT7kTpHHQkFbBrb8/HcSVqJLz9ufo4ZDoOPGcqa4lHjfJHz6v1Dupm2rPVzY06lmxz
	 mchNFYsSaawwQ30mMUdVAtUDJKwsiNW42q23iVgwF1d6sSpMwbVei/99TE/6l+dagfS62gr9T3gr
	 e7nPjvlvJOQHKRXSa872LraS+XiNaLu5aKQeD9OLqvUSwqcbkf0rTprQSilymqOw26jH5adKPN00
	 PB2woGhE+vOEDP03Ts+r4Lpaezo52G9XpdhdIPO46VQ1qTDvAIJ9WPZKQGxtkR0sEZPPnXfK/qyi
	 /mJNxHgFA24oeyW60v1y9A+XZsyEJLMbbrCo9CN8i6VqgaHFI5lON2l0/gjC9uGDIdGF/C+0BSt2
	 DzrFDGkuZQ0S09PzwcXTX0NgvKwyxvz1GeiYBO3wcavZHRE2hs+RyJ2sM/EXhjbizZ2N3oCkwEW5
	 BAeyFPUVcGukvBPaUgeRxwtVgKoZrP43w0lzK9k68F2WjEV4Vqf2zZmCizxjShUO8gbZxXuW+Roq
	 TmmjT+qfWWgPD2rM+JCbnUOxvOHwPTcPBebRurdz6FzzSptc10k7DqRR0bU1BIhTPtbHgrqu4MO/
	 d58fhNiNk7jHm0TgrfJyrWd3VFuFkl/csUSS50/RDGEveDjquJFaQgjFU8vvTQGz0/TfTHRw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: free the parent IRQ before removing children
Date: Sun, 13 Dec 2026 10:29:25 +0000
X-OQ-MSGID: <20261213102925.427303-1-chenglingfei@foxmail.com>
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

Mask the interrupt sources and free the IRQ before unlinking the
children. free_irq() waits for in-flight handlers and devm_free_irq()
drops the devres entry, so the teardown cannot race with a handler and
the IRQ is not released twice. Masking first also keeps a pending PDM
status from leaving the shared line asserted without a handler to ack
it. acp6x_deinit() only polls MMIO and does not need the IRQ.

Fixes: cc0deaa2dc7300bb33e44e52cde0b6947a5d3a5d ("ASoC: amd: add acp6x irq handler")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index baf2bae..0f49a8d 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -355,6 +355,8 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;
 
 	adata = pci_get_drvdata(pci);
+	acp6x_disable_interrupts(adata->acp6x_base);
+	devm_free_irq(&pci->dev, pci->irq, adata);
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921665;
	b=xF6sRM3VIneDrzH8xeKYdSz7T0UCm/65Di5+kFC9V2WG4gzJNoseTaQuWSABDHJQV2sU
	 vpzOvjPh1zCFOYQd/GbhIwp6cJ18EwU2drZXg/iX90nbhvsl5BDVhA09kruMRuY9cFolc
	 J8bCUC7Vdm7tOXsC3ayNMpAGzJFADCsP9+EfUienBo8OHE5MfICwEGLMT8rhEA+LucnSc
	 5UKJsORn9X7pAwRiJwim3D8brlWkmlFKjBuF4XYUNzJF3nCFfHtoPymq1Edbe4IujnVPE
	 X4A5RX7WCIx+WfTfk9gXdnj4yxonnNd3bIVIy8Dro1I4PvoZlpHZuEZIqW6Xc8Oermg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921665;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=50VvAD7O2a85cmgW6caVLhawMPin39wYmOhKRqNVkG4=;
	b=Lg/EOBrCMsFTOEXJFRHB8pLp6NFdXFtRSWF1yOgbqIqy/4Ry7fJjR2jJpRl7gQSMpxzH
	 oZsDe+od2eUDpamE6/ELtpRnFUI/jtl2NZApt+Hsv2c7amDGmJiIbYQOwLH4ybKeUsram
	 aoZ0k83evRuUGH+XKbilBc7ktTU8r8KlPUYqkg2OhfczwGeCg+kJOZKSlwyvhA9E3mU8Z
	 J6ZEhj93jW0ZvI39mdRDeQ1cTxFgrATE9O/b0s5dhju1mT7S0DkT2AjXhWpcaV4GSuA0x
	 Uqk2XhjrWGJMIE2biLFDxzbMvJ0q/XYW7ofUikkmjC/VtEOAiuoRmVsm91Xh2Foy/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2JrtOdfF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E5C606A31A;
	Thu, 10 Dec 2026 16:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2JrtOdfF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D63DB4E41946;
	Thu, 10 Dec 2026 16:54:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A54B660861;
	Thu, 10 Dec 2026 16:54:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A164111ED12F9;
	Thu, 10 Dec 2026 17:54:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921658; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=50VvAD7O2a85cmgW6caVLhawMPin39wYmOhKRqNVkG4=;
	b=2JrtOdfFcrjTUC7Tt3Zqh0eXhwM8TYaq/Q2zIbIkSSElNYg2ZZucc4hUR2xBJYonHC4aqJ
	QxMXmUI+h0wXL947AQJJGXYH0Nm9+twH6XCD34ml9k1y40+y5YfvHi3EuzlhD19uD/btIM
	0jUUB4z8tKhH+cR0EMaFJ1EIAOi/gIDdAIIeJYH1Rj0exO2ENqJ1HqJCX28OCvv6lJjUCS
	aahbRpfaIVSqbe6uCwwT1gL9/rQ2ouuhiL4l0p9wkVoE9Nur6gyQ7TYYwcAOGlYrycO4tw
	7orsTcngmHWrXRK/4Wt52SHOuSdSqsUD/bkV7F2HNWQhBlwWoh791GFrDBWRVQ==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Robert Richter <rric@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Tanmay Jagdale <tanmay@marvell.com>,
	stable@vger.kernel.org,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v3 2/3] i2c: thunderx: Set DMA mask
Date: Thu, 10 Dec 2026 17:53:55 +0100
Message-ID: <20261210165356.178563-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210165356.178563-1-paul.cercueil@bootlin.com>
References: <20261210165356.178563-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

From: Tanmay Jagdale <tanmay@marvell.com>

We want to advertise the device's actual 48-bit addressing capability
so that the ITS/IOMMU can allocate the doorbell IOVA in the range the
hardware uses, otherwise MSI-X setup can fail.

This is also consistent with the other Cavium/OcteonTX drivers.

Fixes: 22d40209de3b ("i2c: thunderx: Add i2c driver for ThunderX SOC")
Cc: stable@vger.kernel.org
Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

---

v3: Update Fixes tag and enhance commit description

v2: No change
---
 drivers/i2c/busses/i2c-thunderx-pcidrv.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/i2c/busses/i2c-thunderx-pcidrv.c b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
index d58c97caf6b6..6ee0e458689f 100644
--- a/drivers/i2c/busses/i2c-thunderx-pcidrv.c
+++ b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
@@ -198,6 +198,10 @@ static int thunder_i2c_probe_pci(struct pci_dev *pdev,
 	i2c->hlc_int_enable = thunder_i2c_hlc_int_enable;
 	i2c->hlc_int_disable = thunder_i2c_hlc_int_disable;
 
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(48));
+	if (ret < 0)
+		goto error;
+
 	ret = pci_alloc_irq_vectors(pdev, 1, 1, PCI_IRQ_MSIX);
 	if (ret < 0)
 		goto error;
-- 
2.47.3


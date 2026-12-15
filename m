Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359397;
	b=XFdgs+2xUXUuigCevlBcFjCRsWFvxowfX6hQ6AfB9Bg/OQngkBhh0YE+evFNA8uAbCH6
	 n1vtd64cJolZafB1xnk7p023o3PrOmWzu9R43PdxgtHgG+N4WTIzxMQ2wsXg6mAnQl3Hh
	 oG5aB9iYxWb6xtdgA3AH2GYL+J7UgE64dAeipl9MsWoDsnFrQ+lJX+A2X2MVm7hOTXzgs
	 hiV5tYYCQ0FZ1kVYX2tR2ozP/7d1dH2qgZNZnvAQiY8s4jYHH9OxIyfhPKBNhReNO4EuB
	 95Zvo7gBROc4teGtWNBTfTIoZQO3p/3V64oVt2HFz8Cq2NOUTYfMDQ9s5hZ1P0JJMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
	b=VtS/bqVFnmSgelCiS0ro48+yu4TGbKc86hHkGXjMWTjV7zA7LPGJr4VT2DYRVrX5RZI2
	 gZLC/6oYGKvEaXaCaJpb3VPjv64W5vxXiDiv49N3nWtMKyBwXqXZNFNAL5y1fmgELLSrX
	 O5s4nVAzoGPOMhdZXTKtMrrC6SRpNKuVyIBhrGt7UlB8yEiRxfjyjiQJGkLdVEaDNmsHp
	 6kc7OKmdiVRky9xQWVDiOwvPeTo9Wwi8gMBLMXk4rDoRlaREE3fa9z/66Sf3hEKM3fRZJ
	 UDtD49H77mFmUxhcEWxNt4G65kjVKa5ZWq+AFHD7qYXjE/+npL65I5Sc7H7sCqZ9vFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTGMttvr;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3014B606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3014B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTGMttvr
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so875119f8f.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359395; x=1797964195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=HTGMttvrXZ6Ub2q1Zhr8P3zDtnYOuHGd4wyFl26EEceGcK2+9ZLjuc+qb+Hq2qVgeJ
         PAg1iynhkU+vKo6tU8pwZAbBZSJytSkVJallGXBSaq96BzOf7WtMCa2C2bgudeQz2n7b
         SQSvEwsjNpOCA7HMb0bPHO9hLlZVXjar1rRPngVplEhdvN+ZThqPTcY31mMBBz3+xRDM
         FeOlSd0/GA47QnCGnI89rDe9ylBsCzxBDbQGz473W/Bjw2tS3NWVr0IvKYuCG3a+SrVw
         IKrX6iw1nILSy8gjFD3sP8Twce8I7mV8ttbEZzbLOm7JzmnPQJGXB4YmXmcB2DDlo0+r
         ESCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359395; x=1797964195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=Divs+bKw4vILzmQ5Ytpk0kMPF8J3oAZBHEp0jp7DVeC7wkaT8l5TeVHe0i4N+Y6aRG
         Ns1pQMut9xB8nRzSN/NffeWTGQRbR5/2zbR/MYaT7QiFOF+JyTV386IOkKvNwT0JVDll
         J3IRpqlxFZomuO8BrWy4H7goNi3JTOWp0GsNd4V+r+3tB1Tl1zFYfBOq5TclPL3WC0oW
         7Q0KGr7T1POQQf+DBaIgpDSfXV9VChregSIRcVFH88woNmfPDQDEZdf0NkWhEPUeetQg
         eU9b5odnwhI4BpbSG1pfABWrdTBGxy1A/W9DerdxcBKES0U60HZ7HKbk1Vi6jgMBcwyt
         5q2Q==
X-Forwarded-Encrypted: i=1; AL+hErHCOQxMZEdIxnswGRWHG1cL0RAVUOknRBIx4lX5EmaFId88Wr1CbZ9jCY2dfecQkZbcaXQkNOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGggZwfP6jspF4oBuEwLMQDeN77iQpHUwXC5VZgWeEkObSbRQ/z
	ZZ+xwBgEqxT2iXmVSHgMOTskfIRsmYgZqDpgyx6FaNBzHFJgASKmKL6E
X-Gm-Gg: AZFdTZcH84f6UaK+hjX97YoTSG7k1XANiehuUgwxbkmqiDYSXCn+M6iCu5u5pNrUoel
	qBtCLyrQujKYVGC4XlKIWhuxF3zI/ZB/zeK9fSUxeVSqVuZSx8jvkl/hUncGATdUq9yvTbdl6YU
	3zIXt5jNT4KHZrluLKhvp9+sT/WacpTzF1DEvigG+l/C0YeWMYMqqV656a9MgR3PMH6qyzLzYrm
	6IBKPevjQlz6L4wJTVS5IdhgVePWMcbSrJk08TGdeYO4itPIlIase14o3/u1igALwJCnnpJ3mfh
	rAOZWndqLa2i3vOsBAVA4HiGAqdD6e5IURv4wuW7BOOK1stIV/M13XPrFInf1pOzzj+xsCtHL6+
	5Mwavl/bJBLTIxl9Z8o1WVk362G0hNA2C6N30PfaFxM3JEt23cH40E5MdGewQO2gVpOOSMxeQOW
	XkP+DZAj9yUHc/F++fDzJJ3peyF2DJPk09hDFR87PzAkqcJWhysC8pMRYhEGXreFRajEtDLIeu3
	L+f5Sxlyq3TtJN5HfABIVnTgImwCfmpk8DCroJ6j9hlVrjL2l9eVLkJOW22jloVgF//WKdkrOGt
	3bpjtB/RCyo05xMxSYbru0qHTkoIntemoDQ=
X-Received: by 2002:a05:6000:40c7:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4ea5d09630bmr122500f8f.9.1797359395463;
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Tue, 15 Dec 2026 19:29:51 +0100
Message-ID: <20261215182952.2883404-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. Wait for it
when a non-atomic transfer stops.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..ae2ff8689435 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -240,6 +240,7 @@ struct imx_i2c_struct {
 	struct clk		*clk;
 	struct notifier_block	clk_change_nb;
 	void __iomem		*base;
+	int			irq;
 	wait_queue_head_t	queue;
 	unsigned long		i2csr;
 	unsigned int		disable_delay;
@@ -769,6 +770,9 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 	/* Disable I2C controller */
 	temp = i2c_imx->hwdata->i2cr_ien_opcode ^ I2CR_IEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+
+	if (!atomic)
+		synchronize_irq(i2c_imx->irq);
 }
 
 /*
@@ -1848,6 +1852,7 @@ static int i2c_imx_probe(struct platform_device *pdev)
 	if (!i2c_imx)
 		return -ENOMEM;
 
+	i2c_imx->irq = irq;
 	spin_lock_init(&i2c_imx->slave_lock);
 	hrtimer_setup(&i2c_imx->slave_timer, i2c_imx_slave_timeout, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_ABS);
-- 
2.56.0


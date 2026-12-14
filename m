Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219053;
	b=mq2Gw6x0J4RsN6is8pJlu7v+gss2fP/xeBSpS/1VlmQ/I+cMcu29V4ixf1HnwczKcqe2
	 3Mxcf0PZtt7kM0iM0zPFY9IA5FJPr7fo3/Bo+OWvGwu1PUqjethLYP56gIMj9vKv1r6qx
	 8HWoqsTMadfHQY2j47Viat+3KjINeOUoJ0GK9s1rqAV1B4sw5ZJaBNFoa+SmPU7y9PCZV
	 H3DACDlhUpu/aAS0/n98waKNofMcDFJO7cyens+M58Hhs0mes1JpXpdgbVP2uele39GEA
	 mmfyn/3DD6Qb406kjlDm6PiTIGDsLI982AslLFWCyu8GlbedoJpCIKSjRBjdpSkK3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
	b=HKq0yqNM3L59OHKbtV4wdBZTFOZXhwahEwRg7w+gxHa/9ZyQUhzI0mq0RZRyJ+llj1h2
	 3qfWaWQ1YfBtA3no1lrVDWiIDnlwd9EuxZbIlpdTNwo6fbju7w1NK7t+85PRtsBj3wQ/d
	 Vl5+UNdOv8uknrKC1iBtR1i4dS0DlmsTxAwHgNdJo0qioqNHx+EJxQgdkQJAfXt335ymD
	 +cPotYuFBNICXWplOaFQsO+JuTNog4ymM2/jSLNQGxiAyiEI4IwZuO+kCNsMbieN0XP1L
	 9UnXE58TWORjjWzenbo0gD4z3vrBi5guluGpNK4XAOo+TBYuvtoGKkAUxuSa+ahBj4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktrCa9Dl;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5663B606A33A
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5663B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktrCa9Dl
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-46556b9e02cso2069510fac.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219052; x=1797823852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
        b=ktrCa9DlJt+jflAhp+qkhgGQ+J7lVuSCpORBHqf87SSbECRtrjlSOe3gbcmVc7WXzx
         /Fbm4VwazYlNTwVb0x4a4khzLm9YShA3mtgOpbdnEi0js/+hg3UpctqEoQaDJMlrOC78
         MPGJRZpq7MoYvfFhVbwnKelzs74TmkYbPYC6hT1u9dmzl2VrPbzJY8ZQTnzzoV3QyM41
         27pBHSkkEqe8lcWGFvvsrH10oCOjo0dhv3dp7ir4diSYQI1lvnsg4u4lKlRG9pa9M1nR
         csY/hvh90OzdGi8sZS5D337wxiyXkfj203i/oWmT9/pxy3OiPMBueD4lnrKW1ApMTeOy
         4o3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219052; x=1797823852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
        b=JqtPrlXwRxlkeOoCrx34xxvz9ND1yZ2nukjRgS9vP83flAHgrsdlHqWOuM8yie3opy
         quDXj0PkzcGrTWQxYRhflT3S7sV1iPt7yPvKTnZI9LgQc5GiBDR6ALLJzyUPz98RH7Td
         J7qCKCDKLpyhCJtzOLwG4Vfb/nmSGd6zVqnMDxpy5J5adHgpPvnn9BlkDCoqXBgAM2dj
         XvlCYOgCWAoVgUPqOyQmwoPwhUeH/EItczDKMrFVfs4vpdf/VwLuJoKxk/EOsXCugTVt
         3zF5tQTnyHX08MdOwNVrwDApw8c6O92rGqBEaKyHPVPTMyFmTWDuvT7UyOwdP4Ydsr7X
         7aGg==
X-Forwarded-Encrypted: i=1; AL+hErGEXM+7FjIjvlB3enphxQNqHrEvm5r6a0wGEwEk9PFsChiANntvS71+mlpBLuxgCagOSdu370M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuCd7QcLlRFtzPveiKbVfvy8nflSvM/yv7kP+7yjPZDTtHe0y/
	EARQqnHAsxHTKKEVnIF+F/XsNH/VJJhzrCTQifbMdSASqz7o/3SL5KBF
X-Gm-Gg: AZFdTZeMxxkGxzjQCovrSnvC2bLO1QsBcYzCXTS3Fe11FL7ttC7zEP12gdM5c0XtC5Y
	xB9tSZuraMegMm23vGpxwL2ZKxQy7OyvLcvsNune0KwaCZoMtMngdVvzAObvQXXETXl4FmbQf+z
	DHz3J8drKlCKQKyZ7V7dQEmuWLjhMblO8Q+Rs4FoadYdGDoA+QxUCN94s1hgzWt2pZm9iulwhzy
	/lvKYB3WVO1Bv/snwXFwS2xMhku6yKLFyy6Mue7iDoNdJPiFHphTfC2lgjHQ99SeKyGvvMZM6KG
	zByATxUEH3opoSsTIhs2sYBcol9xS7MV/O4YSQiRx5l1izB8IrClIOVgEcHh+1kcg7MHU/tq5YW
	MILZgM8dLL3EByS9Io48B802sjrtxGgDZke8RU30gumMbopfVMKKHnNdvh8kSmagIJexno7M1vB
	L4ExnAiXkcEpnSSMhdl9ONIwQzJ0QYfi04bj7sFgO5kcOJqJADDoTdNB14oM+c+SvGkFt+wYAPO
	i4P3Cab64Ytlb8yoelBmr/Wi448+YdVsyptgvdFbD/7MCQyFSo0uqXFaz+p5QD95ZX0az3mW21h
	tgK3A4nVDXP91vJThCj0gJQdS2kS/X9+ZTEqdtnRC7E+SLG/Ukm9ey67A+tr/hDThrvZI4CGFSD
	VuY2n2KAZ47A2AnT/zPKtLvWBmmuxlTnU3V48MsxHSvJH2AyikaBqK9b52aDUfEGgXJU48l+PRL
	eoUdkyD60o2GYaKCOrTuXhDGh1v5bT6j8nVAM8NOUuef5X6d2pV3Ij97kFlYQeQWb7h4oDysJub
	lB82g==
X-Received: by 2002:a05:6870:2394:b0:462:ef7d:2a4c with SMTP id 586e51a60fabf-4fdb2fae58cmr5091086fac.8.1797219052303;
        Sun, 13 Dec 2026 19:30:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 20:30:45 -0700
Subject: [PATCH v5 2/2] serial: 8250: limit peripheral-controlled TX DMA to
 one block
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-2-954aa7c4fabf@gmail.com>
References: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
In-Reply-To: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When the transmit FIFO wraps, the Renesas RZ/N1 UART can signal the
end of a DMA block too late. The UART is programmed with the sum of
both FIFO segments, but the DesignWare DMA controller uses a separate
block for each segment. A transfer can therefore run past the end of
the first segment and stall before completing the second.

Prepare one contiguous FIFO segment when the peripheral controls the
transfer. Limit its length to the DMA provider’s maximum segment size
so the controller need not split it into smaller blocks. Arm the UART
after descriptor preparation succeeds and before issuing the transfer.
The completion callback advances the FIFO by that block and submits
the remainder, including any bytes at the start of the ring.

Fixes: 59449c9dbdaa ("tty: serial: 8250_dma: use sgl with 2 nents to take care of buffer wrap")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 2dc47adafec0..a0330c6e3b39 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -91,6 +91,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	struct uart_port		*up = &p->port;
 	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
+	unsigned int			nents = ARRAY_SIZE(sgl);
+	unsigned int			size = UART_XMIT_SIZE;
 	int i;
 	int ret;
 
@@ -110,18 +112,21 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	sg_init_table(sgl, ARRAY_SIZE(sgl));
+	/* A peripheral-controlled UART signals the end of one DMA block. */
+	if (dma->txconf.device_fc) {
+		nents = 1;
+		size = min(size, dma_get_max_seg_size(dmaengine_get_dma_device(dma->txchan)));
+	}
 
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
-					   UART_XMIT_SIZE, dma->tx_addr);
+	sg_init_table(sgl, nents);
+	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
+					   size, dma->tx_addr);
 
 	dma->tx_size = 0;
 
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
-	serial8250_do_prepare_tx_dma(p);
-
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
@@ -139,6 +144,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
 
+	serial8250_do_prepare_tx_dma(p);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;

-- 
2.53.0


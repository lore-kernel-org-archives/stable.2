Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388018;
	b=BjcOTpLxIAwhHGsuy9C8fdQbPNwea3h1lUoB5z+GlgW7lDkLtyi1nA3F12U5qYaRIy8k
	 XMKlr3VAjub/Eh1iOYnZ3sGImD9dxxLd8DijD/aol9CeIV/rMphztfFncydFtB1Ct+5LE
	 tjrFINhRS2M2Hvp+LAQyUmxsszUIAqPws+3t4O+NT9PN0FjuKNC8PaPvOoBqJeSMmmPmd
	 Qi+XbPVP6Xzv4LHHp9KRLp8X3mnZPC6DeRHT+mxXZGL5YhjPUKazk7jBf2lDX4XPsEYNu
	 JAMNaRWVXefx1lBdfhVY6N0Cgb0lHKtRPZ0mPiKcL8g5SmjK0u35Asole7gU4HCQsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
	b=bFhkloeOW1FQIoEZ/M/0Bhy/3S1lnYjYg2iXBHu5U20CTeuK3+IfETxqJk+HSJ6beFSH
	 BYsbZUfh3wO4sJvuGWkXwZgvepmB9cv+8hxVbuqDeW324OlZ0pwuki4UlmNAtNjHOEnuZ
	 irzQiNq5ANpHXYMvtyEyBngfVweLxsmkUYTF17gjfTQ3dNwaorrrRJQb3mbgHlyIkDdZ5
	 I4Vm4smI2qx9T1oYiRhlqplNX9VhzeNMJ37UurfaXrVahTCVINNb98BHxxI0hXDtahsFQ
	 P7WuEbtZxyZWSooWHnfZ2e7e7sESHBOSb4QFe/uNhlbMLTNGRHuqT2IZTqzPEF9RcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myWh9FB7;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AA1606A6A7
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AA1606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myWh9FB7
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866146dc791so717910a34.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388017; x=1797992817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
        b=myWh9FB7iD0ykSQqEOlu0yIo7XhNhZUNCSXzGA6+M9fEHsXm8bvLS6rJ6BEYA78MB8
         y+Czt3Kc6HUnp5A2IXJCBfdTW7NifKzPk+C3KlmwLAJAg4oN2H1+Oz4QenLVAVyA5NLk
         UFa19uQeYAlAiOZDhzCSEGyqz3x47y2CdpkeEoCV+F7dz3+jZkliMDOlCvFMDfsAenLy
         P7hcZRSF6JlFwjGjrdFmakJZ8OoREIc2I109wxSnL1G5H6U6XsTOGiKKGjKbP7By8Q5L
         PYrwwhk1/Bl8yPpMaMHA9iJsOiW2OHastHr5v2wZYQxtqd3Bv0HuC+mAytY8QOd2Imo0
         y+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388017; x=1797992817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRfQUPUIDU0MY1+O6e4iKNWtXV6o2RVcyZemAVJibGw=;
        b=cEziPtIw2otmgm5mQOQMcYolayD3pTjX++D1ca62eDfPZLMkACQTOjG1gB68F2h9Li
         yz/TwmzJu1KTeLjAE/ok4ITZme+f0nefmfCW1QZ3rxYDMUIq8qIHUHGZiJ3fNyd7jovB
         DICdbac4aFGblZr52q/vYOi57vU60teSyDD9kW08i1AA/t78MrPYg811GX9tGTn4cvyW
         q2uxLEzpWL9xzO2nTxZvtxr5HnWv6xUjTaoYrwHICzYAhyu09p4miP2Gwv8ri4BnSsSk
         WlSPp4wWltkHCAeeTktqfVvPS9/3xFWUkJLle13ACVJ0iMecePDV7+b58ZBaz/Bjq2uM
         E+iw==
X-Forwarded-Encrypted: i=1; AL+hErGOzeiOE7jWWtFz7X9UsVyfVowMDmyHeLXBnix97f6qwW58zGfAKu2qI62nf42rQl/WtQchmoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxeZ+M9m5A5k2lFmROV60kpv6sQebnyQhnWL05jsV6D7gLG7P6
	BoVoSNIIhHwrb5p4iwXtYHdxSgZ6rRiVUt4yDIBfCJPIrFnJjlk4c5C9
X-Gm-Gg: AZFdTZfPpJHlYE9MSLrTdZDpZs0NY6U9hU4+FvDpa4qfYmuqTooeZGeNLjPY/F+9gg4
	4z+pWlT6rB3zGHQ6dJIM5oAUf3rti3DJ56mHCQ4W+YTBWU3ZnKwG3n9i7dQWSBODROFXjm4Eywg
	J+P4iv0IClQO74NySLs6zVTwg0eKTgRTccGtY2ndeU4fKI+xl8+AhYgtxhwWCjwCHAK/GNzIZmI
	9Dlk8i71bZzdAqwgb796tO3ui1chnj2dt5P9dLLSD5rRblGlrVCjW5lec5bwlvBpIAd83WfgabK
	cTIQFEY5jsfblXBSMN53T4tNGuhBrW3CRs9KkoJB81KjyGmyHxYv8QgMldFlLjQoPnc4F5byWR3
	+67ya8BqmaYChzvE6j3q1+QH0RjJ1+ZvYiPtO6wobYNCDcxtMyEEYOeb8j0xWMSCLso1RX6Z3NG
	ztX1u8WlLUvd2ai+R8kDOCmR56Kaj+Yg2OZWILDxnWjad1uCpHQM6aRx1EMzVBz4GrciM3/2tdE
	BmTfHfgmdbTCL0i8/lTeLvctMcK6XHWOPpSAnqAqhT6jMDfCU7FXD/U46MpyHwD+1Q2IaJwWj0I
	aYTM8pLHsSb8FhnKk25SW2PhGr0/Gnty6m5VZJjZQBRw91unf38M0fCrvkJ/1s0HNz5JlM6wEmJ
	67gvKj2qT5uW4AhB+xX20vaxB3V3XlCZd0e8vh+f+Nfufqs9724UDYpMRF5t7YeOovx03kMlFxo
	dEdna5mEIMMBsKPKdaR7DxhLJSr9kxjpKgNJ8Y4YpHAt4DjyCZjg0yoX2g6fEme7ZVBxE+K835h
	0Y=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr390912a34.17.1797388016985;
        Tue, 15 Dec 2026 18:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:46 -0700
Subject: [PATCH v2 09/16] serial: 8250: calculate TX length before
 preparing DMA flow control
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-9-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Ferry Toth <ftoth@exalondelft.nl>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ac2b430320e5..f05742bc007c 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -111,8 +111,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -123,6 +121,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0


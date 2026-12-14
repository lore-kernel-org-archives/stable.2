Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219052;
	b=Anb1rV2ffHKrweao+NSSbxYjnpymoQU168PVnB6UaUXc3qqLoJZ/Yo9BelTstniTeKaF
	 984gjFojpKxSb+LMJMDzuzmwzm9uPkejyaw0llpjDDYP3figkO7nurOUsxBn8nRgYMF79
	 wiHa9DEjD5Ja5qvrFyPki3Fj+Ctot/BQcj/6oLC8HPW3pw//P/7wri4vxaaIoIo5nEpFJ
	 FgfBMAuLcJOTlQmywrLveH5LnZbohJVT/I/ambTF9k5KBF5E3JB1PW2dy7DkHI2A7y0CQ
	 Oy8WUejUA/zwGZExRAuSpwp75SAEoM8Ok+g/3uBT2jUZOFB8i58/pJPTxZSCHywHIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
	b=JT3KjNzMIR4k7gGT0EzbUDMhug/zdHYQBkqHo2hKV5JQT7YXCGxjX6GrGKK1hKi7mbHL
	 eipCOA+QSZU1IEEWfTCi38gmPh4omMCubMF9x7YoO/IXGyXaTibjZON6rqR4qfWijTygd
	 QtjeRyE1kZfBZ2P28+7fXDgVqLrZF2JUbA6nTnrq7OU7E+kZUQWt2ngc7n1cf8KoZt9gH
	 IunkqS/Bfb4Lkajj1fvwv410nK2aq8GH92pz4Vywd5Z3f1cZ98meHNogK45kx12gU08LJ
	 i5hEWs5pk1PPmGz53X7yvo8V/RCPQ2e6CXYyUPrMfq4HITcSRsSQry5NayItBONRlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGKUMK7v;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F6C606A33B
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F6C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGKUMK7v
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-483c607ccb4so1536357fac.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219051; x=1797823851; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=lGKUMK7vpITC88jWT8ql0muuR+AzMZ/pjzekHVha7ixFkgOAcFXxyJxEP7Ugi3nF0W
         S/WpD5Zbh+jbukUT+cC57bGVT1dudqyXdw6hD2MAT4RIzUybe2fzazPALy7Pphxfkivi
         i5XJJn6O6qLoqZNuob3jQqsaiVFpn2AkAnYZGvS07rjmyhXdx/KjaB9fdHA1Juo2wpl/
         MxtgwavY9182WSVZP5GNCuNBd1AArgHAzNSxsZCwr5DAk+pLBLOXD18MU6AvyvPQiTK1
         pSl2Rlx6dUFwxzNaAjMeRu59Orh8e5NToTjp6vK9yPOwnNpd6/SHzHDPeflvyTzhmAvX
         1I1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219051; x=1797823851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=LyJIa2eU/VDaulvxQL1mbA8+uhPFtlwKHh7iKwwl3vNhmZ4liigqeBR+P5bpI632TT
         LEVISB7tzoYZZ/BgRR69v+RB33admSqCQyJFf+LqBWUaKIecA7ePVnoEekMpgjb79K2O
         4NqTlcKoyvz9JKuA6XBnOY96RM5HFDHTC2p28hh5YADaNtJaegdCfrRp62WBqbWhll5M
         NLdWzYXj9vToshq2EWnG0mlN8GGIRu/PiwZ0jnGfoO52jeE+l64yLFet3ihu2fIG/Cmv
         ItTXDwdUORrk8WoDNYG1VI5rOwYRIH0VXdtT6XEfRPdhWAS9aXQTTGMqm7Nf743mIarf
         4aWQ==
X-Forwarded-Encrypted: i=1; AL+hErGeFPtpPS86hT+lJPCdHBx1QqEFazurUctX3ojV5k2i6eNrCrU2kGCQfftbrVJ9qAqopUOxMgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gg5UVB8VFSSmGmGmGNdOjdZ0KnF3HwQpXSsqhDZpauIcRm+TM
	K8pM32f/8EmxKzFoq8jgLWF1IU5qK0xZbgMt1vUCFTzZgT9dekve9JSD
X-Gm-Gg: AZFdTZfXr+R9Utsb9SeMQmSn64VVO7tj3wwTY5sktD3IZXkDJyumfUXU0sbM6nGojdM
	4+e9cEk43rodN7GA/5+lzndx1nvfonRlRwrxLWoa2WUPss+//xiHs0TfbrM3Z1g0drRu7iNmnvJ
	tNRgTVGYC54A6dA4ZXmf/sCE63yVYf7WoCS/ItQFOrNFKJdvHRTglopMgsCzI8YmxX9BhkTFQHx
	Gq8By66EcN1hmo9KF8asXBO70+petduhGf672iiFpEZlNdOyCVoszAoExWVNU0mvvT+PMBA/8Jr
	k6hXRIgwOmUO3YznqbcVr4Uod7Lgcvbnvb+KCk0k/rWqw8R3nCFFRWruqNVeJzaBBsWgcwxUBF9
	5st6KridBejr3WMm3+IlQ7foT4r5Z4rWrlYb9/T3lr01HY+Q4UBsGlQOLwJPu0IdQqzVSCNIfZ+
	2fSdDQVmpNsinkSc2NZ9ef4RpWX9KJqGksb5L3vwFpT+vcB8NXph3gEPAlGe+IotThH6T8QEPaM
	+t8PDsU54gv9AWhbQtVnjsKqVqCr5G7zA0kddthlF4xAx+4uGXAxo70sGmTECRwBo6MlbnOMsx8
	TSlGc8pyCnSyECKiOK8G4lQyau1jtUXB4A4gWMJ7Xhp7qO865/fIsBr91bye8EAMCJmX8NKTGTG
	Om34s/LZBoYr4KU7HwdObaR7N1nm9Cb8NhDBwtC8mtUBWhMwE/lPTdPbw0vtaFBQcvPHSRa1pxr
	VshLTz9zr1xNYGpIgLib9gAyFtJqDxQaRq/NrjQYL/W5pZyeRCvoWihik3tg110A0lNp35gCEiQ
	jWB
X-Received: by 2002:a05:6870:80c7:b0:4a6:d647:9bb3 with SMTP id 586e51a60fabf-4fef62255bcmr4637612fac.57.1797219051313;
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 20:30:44 -0700
Subject: [PATCH v5 1/2] serial: 8250: calculate TX length before preparing
 DMA flow control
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-1-954aa7c4fabf@gmail.com>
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

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..2dc47adafec0 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -110,8 +110,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -122,6 +120,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0


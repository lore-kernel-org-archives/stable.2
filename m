Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388019;
	b=Ia8uucYJdXUtzdRTu1eVEe22LLiG3qTOOYUwJ82VSprsw3SwoMzWWTpJ38v4YuXc9mVT
	 aUeWQUOd3Va16t8wBGLyUs4mEYy207e/ej/JxH5qtxaps4SiI4zrOi00oF0LrnCjS3adZ
	 JrDVwR0+/05Kv7LkfBssssKR8THoCPYJDDPm0MmN9PG7QapABoIjhq0buo2qpWgE+LhEJ
	 vI/+WWlrmTINHpQjIVdaWAEt8VkeJGqZTe2wpahTOIBRZuRul97RjyKz7IJdiCH6EuTgi
	 1KPaPDpDC4FjE3OPMLI3/qUyTUSBhKm+0bWV9zsLOOG8Yr9ZL6f4l72lSa3lOM/pqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
	b=LwBb4Re7YqoRa0tFGF01vGP9UF5kFmNvXKQbk9Qb8g02Mh4UjDJbGK3V2NYD8ZA4Hd6l
	 5S74u+THT9tTRMzAmDCBcuXf90BZQc818kpCDDvarSWSOY6+BBub6iPCLaewuG9sNhoM6
	 T5G3SsDT2DwHbicfG0VR9bAAOtJWwqHYg6gYAuDSeBD/tjbwWxPgkOC4nbnE/lRg7q4eE
	 1lOCXC23LldhAhZ97cPYJ2F5PxHTl3rxwj5WPHB3N3N33Iq1AQkcesTBt7KwYQsZKcY0T
	 1znc/Ov/fbZDqUF0xfT+mFO9AZIZKzzG3KV+wRXZiTXnfzrVwKt7R+p+vNXcsxHFIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxMzyxo;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28AC606A6B1
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28AC606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxMzyxo
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-843cf077f10so1252056a34.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388018; x=1797992818; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
        b=awxMzyxoRmM8zckDNjxi/JEeHLkEDImq0zkCD0VQUwJFVe4M08u+6clvNeUhTkmSM9
         WW0ReL5pxH/FTwZDfLU9tqTHec7zkQ08DX6ddcjqeLwAwRkv4/teQ1gsbQp2N3SxXpyR
         WZDW2BPokxXX+tyuWtaQOR9COCdD8RFMlZ4ClSRjRfG+loBeXgHgvWC83/OruOwhV9mC
         bZuvh3vt7cxY7WTKzCvdx9KvcCeQUBJWUxFN/nqSueFVa93Z8pKMBHW9/PlD39oPYfdr
         pQVvzKdQpVBZjrwW/tTswWyWXi8Po+M9Ld7klDTWzdS4IkPx+N34K37rLTTutmV9ChPj
         2aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388018; x=1797992818;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
        b=ky2YV0zPh3CXtCaWKyGC28smK6AsO88LqIRSRfdNf6bZ7w0VOl5wVfz1Ga7NO9yJcO
         0ehI27ubyhkd2PGjv/zA+g0fQcbZ72tyHGkyfniMSRv+rslgyJABe7Jy914rRBgcpTt3
         5dPycsJ5VgrIUX4DKzHgGZmLV2J/bu/mPRiD90x+Po89CtoXTmVHMKUtLQdBx+BUBbEI
         qdzAijYBXPk1RZYM6PF/DgzZUUl6CAEwpvkXV61PUE30EieWMMBGh5rje0cXIqdkb1+J
         gCWOM+rvjJ5GUZ3yZrPWQW1Vau2/bh95Me1UzTWkEmNHJv/LV08vY2LzCAQ5fgPmnWSa
         aN9w==
X-Forwarded-Encrypted: i=1; AL+hErGPr4LFCT3z/mvlQYn/IIdgasQMbdgsxMOb62ullWIH5LeJIHjOzAePIvB77njsT5dxUruyj0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGxbKPATRUH66vgUu+/5mQP2fWAcdw4nVFlZ7o728kbcFMMFoV
	IYuRs+IAklnJTrb8aXodylknrJ60isbEjTA6/8rl4nM/73YZuTiaIZLX
X-Gm-Gg: AZFdTZeZ0hORCqbgefWQhi/kw16xEXrmxnBEZij590/ImdCwuhZNGFRfhY/PZqG6WIq
	6iEVjD5xquZ8AWi8se6RrYg9XS1kpv79aK092yoNmPP+ZqZMPZ978SZrD4cz+p3ps4AGfyfDbaR
	BWe3gOzyGpaYfy3XyMjGtxJL6nwlum3G6wb3C+i4nnKLqLexbYAee3d9wjGXcesT7jZ2FaSR6zi
	rDmD/iy2Vo+Zj2HrO5APCuAh/5sKdYDSR4Y743KQB/3sKbtFTT2XBrDtAsFRHp9x2MG4lZpa1M4
	kLvLuQlXvPtEY8G15zbqenovIUwY+wyLX5RNryP9iVnoOtO/O23KqvYDx+yYiL4sjE1mtKkrU9B
	Hpd7PbyC9TradTIS9kehSUWLwfINsYuczSG8vPNr91YNRELssNRQen45/Tq2XIYrZu+rGiv+Dix
	epSIdFZWtaNTxUNYXt8TtNMQkHMH1VfY6P4kttcd0caGUJkhPq/CQEYN/7K4omWKD0SQIoOB/u+
	JdnqpiMJK9hEI1wpydUsM5sHNX+H9TuuIsoEC+yYYyvf9BqPds5sDjTepU6XLyBDnaBM2dB52hF
	njiYAqX0kn3peXDPHKbUlv7koYuPb9fGI0ndM5uFOfkEwnRy//waix0MZQR25iaEO+kK2T1/xpv
	BdAxKaAgOuwGJxbkyaZPoWQOqslKNx+HdZyc+iGp9dKNa8cLg04TL5HwcQ1rSx9sGiSYGeMuNKD
	K5Hw6VvZtevs3+hMFMcFkZzNQPYksP+UeoBkNRaTGobt4GL3IJhFgfeMOAYpkRdLj+8A/NXdp9F
	Xk=
X-Received: by 2002:a05:6830:44a6:b0:862:a48e:24d3 with SMTP id 46e09a7af769-8661cc69d72mr669296a34.18.1797388017931;
        Tue, 15 Dec 2026 18:26:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:47 -0700
Subject: [PATCH v2 10/16] serial: 8250: limit peripheral-controlled TX DMA
 to one block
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-10-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
X-Mailer: b4 0.17-dev

When the transmit FIFO wraps, the Renesas RZ/N1 UART can signal the
end of a DMA block too late. The UART is programmed with the sum of
both FIFO segments, but the DesignWare DMA controller uses a separate
block for each segment. A transfer can therefore run past the end of
the first segment and stall before completing the second.

Prepare one contiguous FIFO segment when the peripheral controls the
transfer. On RZ/N1, the DMA controller allows 4095 transfers per block.
The only longer segment is a full, aligned 4096-byte buffer, which
takes 512 eight-byte transfers. Limiting that segment to 4095 bytes
would force byte accesses and a second transfer for the last byte.

Synchronize the buffer and arm the UART after descriptor preparation
succeeds but before submitting the descriptor. The DMA controller can
start a queued descriptor while handling a previous completion, before
dma_async_issue_pending(). The TX callback advances the FIFO by the
completed block and submits any remaining bytes.

Fixes: 59449c9dbdaa ("tty: serial: 8250_dma: use sgl with 2 nents to take care of buffer wrap")
Cc: stable@vger.kernel.org
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Ferry Toth <ftoth@exalondelft.nl>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index f05742bc007c..05f07f42140d 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -92,6 +92,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	struct uart_port		*up = &p->port;
 	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
+	unsigned int			nents;
 	int i;
 	int ret;
 
@@ -111,9 +112,10 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	sg_init_table(sgl, ARRAY_SIZE(sgl));
-
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
+	/* The RZ/N1 UART signals the end of one DMA block at a time. */
+	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
+	sg_init_table(sgl, nents);
+	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
 					   UART_XMIT_SIZE, dma->tx_addr);
 
 	dma->tx_size = 0;
@@ -121,8 +123,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
-	serial8250_do_prepare_tx_dma(p);
-
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
@@ -134,11 +134,11 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
 
-	dma->tx_cookie = dmaengine_submit(desc);
-
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
+	serial8250_do_prepare_tx_dma(p);
 
+	dma->tx_cookie = dmaengine_submit(desc);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;

-- 
2.53.0


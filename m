Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321656;
	b=0Yus0vxHdXGp7aJOLCFt9q11cP7nEngIt2B/hijwDx4PbQMNjAk42Oe1/vpmHUTTCzO6
	 Kc7LEN5RmGyEfGKkV4gexuqnOCfVV2rmQzpG84nuzZpEfex8OM6RMoNv0chnLKsKUmLd7
	 Qh/ABUNuV3fHzVsZiT4HumrJLeItEaAtLRc9VM9bawejtl6sj0jR1nlJIjbTQXCUbGRd6
	 GBoNuVutJ/jgNLJeqzzJSQP2ve3cE8G9hgbRTax32S2jMaXVpIlAu+ZVoHK7RLSLHqrsp
	 gyaPon/KXPEj/DbPvfe8THirPXeeaJ5S6MZTdMKqDkn7CHbEf+rXz4oxTrG8no72h6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
	b=zes7G1KxTbOzTxwVzfcX0YgMiaV/t3S8dMAAIhYw7Ow238ZPs77hGZ4U+gQOpslGeJmL
	 m/hQfZPPyFy/EWC7reZhCSN1/jooROgynF3+ktKKGdXhx+GfhYV2aCMetJJI3WTK0Gmwg
	 XZJUHNZuL21Xl8whZxC4Yhc7jDgZkyni+6BYnfXCiSkFM+t0GoVbPmi50yPNfuJb877GP
	 wMH2vjfZFrofKJAp9cwiyMXD8m76z0cR6OF5hU6mqP+9s61N6GjaiITepxd99O6NpyTbw
	 L5QV4Kd6GX9FnFluSdVKdgOwcG7+ecid3g4eRvi9YJyc16w47fc52DuBQ5R2ynYa6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvzGUQBp;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201BC60A3802
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201BC60A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvzGUQBp
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-502372a0d87so207290fac.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321655; x=1797926455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
        b=VvzGUQBpQkXUrkzPNcad55XBneWdRhlqRyDCzxnDY2IikoGdcUBcP25DTkGEcfpbmc
         kj29182EhS4HWEisWepfTDwR+ARMkoNeGDOdbLmnssJpQA4c9Cz2/6c01n2SIZRzhvfb
         QN6BUY5ruAdtw8iZHjWxACTJdTAfOOOnyylkFHG624SJnMw3qKYvSYfkDCOIP9H3TrXT
         jLEDOL+L1gLzI2FPa8NpQRUpn7YrLddkB1PFfenHSY7zynPbIDC53MLHe52LAqHqZUd4
         thc88L2JipWwXV4x7aPN/6hOrCgc2a0SeCIPsehRYTDOAgMuerWBEo2ZwU24+tSdNr1O
         89Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321655; x=1797926455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
        b=jNYWscYt0u/wkCbLa5EoecGl04EKDDaxBFHfCIaBohlfhO6SwD5I7grXfvARufwaF/
         FG8f4HCZUfsvjMIuT2R3A77F7YP2MyW5RjoUnVUys92Dk9nnkk9Kb5qRZZ2FvsxNFMqY
         ++bY1G56yCVUA1XJoiU5OW5Qzd2JOh+8IJavbZMg7oH0XySaROFqFJnxTl2rvlpDPO7e
         ivHC9roDZaEc5UA3ZJSaDwYKpSNHHRJeaCjD5vjwqbv+C/6gxHC3gUBY7+Fqi6y3QrgP
         oDz5BcNLRQ377uFfCbmhz5Qrti0yiE1cJcZi8s2Bh8MD/DrA95pJ1ff8y6rQy0JtC6Dx
         zMcw==
X-Forwarded-Encrypted: i=1; AL+hErFZL1wnozX45auvPeHNH6dDOj2i8PSIEL7xy6+FT9shvsI4Fh2336I6G6Fw6S0K1okyhla1YzM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Q4EFflh9tejjT/UTq4Lu1Af6wAa9j6GSzVn+ZRWV6zb52y/KD
	l5ersmgSJWrUQpjc/Yw+TJzga7Gi9fqxgsgj7YfA56PRPMgqyCzYHjeK
X-Gm-Gg: AZFdTZcGsk2r6Boqfb8gHo+50HQ3oMIY+A7xed5XVYn7FHEFtx/UDWBLCSxeVYR3bOF
	WOLZqMZ9oxQ9Q2oD9aS18sgtJBIpRM9ThG+aZtxpvPTq7VRDx5zx4Y194MluF9yKbV9HHJpuZ83
	ttTZfVQIiPC404SQFv5WuwKJKEtZP4yv/Ergl4cw8BbOC9+viYgYv3pIhsCDEF7wwp+mehz7dGQ
	aubYnJgocgZ+j8f9qe7zqWpRqzD+8oMNLAEU1FT8YAJ9YtBhBrrTJVevjmvcww7As5pyMUQoOX3
	ZwndJh57WG00a3u93cyVolAv5ayo2lCeSmsp+xiceEJPtDGDTf5uhsasavmkcIvdOcOsxfc24Kh
	HOB1wiYBCGiqjFXvQ+yakwm10ef60D9pNtbOu91nV3Qd7ZrwLNsPl1LdZmVBp6zhmrKJ8pQs5cw
	0A++HuclslGV9GEcJlqsabhax6IM3khR0a0p+qgin07SKsCHuClb3TcDrbleHJNvr495fN/WDd0
	iJ1s7okQe7lAUdadKNOIkGhIm8CG+EaDCCsPIZ5BtHnPhNZC6JsCAXYOum/Gg3DZb1ybO/sOceH
	fg9FJ5lLf5odV1Ywjmf3aRvkqidVtsmhLmSacQ0qsAml1QKTvxby5xY0v8H8fCcPQUUPMLDLQbs
	/pS3D6feGqptu3nKSsO5elssYuXZdaGKO+ZfW6gEzUock2x3RlxYXpbwESW3eOP66TJhBPOVvLU
	etKaGDLAg/U5dolVJtVzbc9A8Z71lTJULZ1vqA/Rhp6nlhHggtoB/gDxIo0draQZMMUgbpvTgVp
	u9G
X-Received: by 2002:a05:6820:2207:b0:71b:df4:1b35 with SMTP id 006d021491bc7-71c623ae440mr7390945eaf.49.1797321655098;
        Tue, 15 Dec 2026 00:00:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:35 -0700
Subject: [PATCH 10/16] serial: 8250: limit peripheral-controlled TX DMA to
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-10-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
index f269fba5cae1..10e224aaef02 100644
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
@@ -135,11 +135,11 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	desc->callback = __dma_tx_complete;
 	desc->callback_param = p;
 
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


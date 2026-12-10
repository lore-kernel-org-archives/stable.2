Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946576;
	b=UhNoE/1FzHT/0CZZo/IfLBDt5pwHRzfZ92p5CJqxoiasdfLzNxoV0/I1cdQ0uN3xcVhA
	 NFfCvbpZXt5LOcmMKVz6g0n7KqhgHXxge6n7cq9Xky/DcOXpBUkXYYQKPB/3CGjsY6xX8
	 dQTXVlDW1k2c5fCpbQHfmG4Wiycmm2cJm/GyqJUdVJLJ0e3f8hvwO9dVD4guo30xP1aji
	 BoF0vk3tlumnxvH2oe3bRnl8XEH1o5J+DGKoBb+uH3QHsoK56I6X7Q8hwAfDJin6OqaQw
	 ARfLwO4BH5u5yLTm2P1sdlvdZUgvUYt5PuqgEf87BOIaK3Ihp5TvWpfgkonJ5ZprYng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
	b=nkeei9trwEbh/Q6pejRvCD9v9jiIuqYk7okrytqo+lgvmwei9Gfq+x4K/Kd92p42Wdll
	 WRYu+TTZa66Z7xXPh/xAWpxIUM5v+u7FdwOGrE8v8wC+YzZibWikdcvKh2Pi4Fqbyf/pr
	 dlqWsh5pPx9HwA6biIbT49Z+Ti5mBCj4GwQsWGxv8KYP1tMh4yu4Zta+O8iAZ1YDGfRKa
	 QKZ+c6ULUyVMV9U28ymOWCNeEKZQZWA4JzPWfjBZAJvhjw9frvVwDV+55qKg+A2GKE9Lz
	 QTtWV8nj26ppX4kD2Up/YdYYxC5gN0ayVhKI3MWDWxwYE8Os6iwKhi6cA6wT2evQ2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiO+infS;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AF1606A330
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AF1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiO+infS
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8629ef8613aso201503a34.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946575; x=1797551375; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=HiO+infSiNFU/D/iyf4lehXRk7wWqGqo2NelxtuZSJhVKBkLehhAUTXMutGHJi5Ob2
         BWGcmtBzzkLsy5Leg3bz1kOTBvI8JL/TQ/TmpaMF66u34h8kc7wSEaZK6xxCmcrAXui1
         nLmew+OtzS+15ecvEjw24d89F1wgpUqG8ou3UtjyodTQbImpxbtczBPx+p0jkwtL3Qzr
         z9X1b1YKjPOpOJROUWFgFqJsrmomoNOr4Jquub/Yaekk7kiiBNPdYIlouB+QjEM7oECh
         eOHJAhQxZItrb1Xdi5zX+fJR8t5nPHkqtAikY/F0elaJUEFZQ3AJLWfAUosqNqlvdnGF
         0vBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946575; x=1797551375;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=2R1VGVAS1AZNod5Ibp7zygcJLF30e7UwVq+JuJUxle7on3WY2Hxa1EUTiTXj1jhy30
         AMM9mwJjpG4jwujDQqlK+Re5b6EWP5nkHn7qS5ROZ63kIZ069eNzhQdknTlY6ee8giRT
         wxWWye1e0Na3kjb3v+dNzciHXYoIHojf92a4hNUAKzcHt1LAPZ2r2+ngCc0VLJ8HNDlb
         TLfTCpkOpcnIMrrnjvyKgQx3hppiPJm0wWxDa/JE+LyanBQvYhmNnqKEaIAsbAY2Fumd
         L14QMiNyffQ4DMgaT32PB3sKidA6tl48+yAm3CW4xeQmw6/FJiIRFPEmMIlFug8xfJlH
         6N6Q==
X-Forwarded-Encrypted: i=1; AL+hErFwXsXLwvkUVPsZUWhaa7KZ1/lAMkASvSoxlftkEtcXBAEUMZS0t9PPieSAYSV6fyqdjBniQ6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8znH9ezU5sqXdn6lNUIB9+Lla0LqARysN2bzkhc99/Ps5VXW0h
	YGcYf8x9ISNd8HG5MUVkkgCCt24scyTzXpituuPwNQcTlsGSydUIISIe
X-Gm-Gg: AZFdTZe5c5bW+XGkOEdIkez+3qrpXZo4HUEOCLe2bGGu99F+iGHO8fPb51/SOKxDYaO
	aw1mqNBAYiGD4DM8MqkfTGLVzcKL2CbsgUTJn25MrHzqAiZMN/D2iy3FWlzQuHcWqTlTwyXhpQR
	CAtskUwVe0vRW2l2VyT/BcnrqR1R3QGsqcGPG5eDfsxm3buGrUJns7rTWDkE6wCip9VM+SM2YSV
	hLfU77V1scFKnpfFZw3R7qt+EI4o+SzJO5LDAWKACDa2xhjUn7fVtBhLpjnKfw5wssICpLj278+
	YIkDhTsM3QsdRPTzPvoZYy5niu6JWggHFL3yEroXaj32OsjOoOoJLe26GoTG3w0GocTdf8FJgnH
	oUjAFuktK9tLiAWz2nMT3O2qho70Rze2bxTiZY/60faO2a2IKeTxfN06ZHe88S0oGjhhb+xyUBn
	lvuLtVMndzGV/ShDQ9YW1R1f9WcmNONKavPCRJqVxOaJEVu2tWnHMe/Xg2/YQxvFImaWNX6ruNp
	R6US1usCpiPkKxRSkSaWMRC0Ua3KMt523hNaBknCu9gf+h4Iu57Uyokf07cVWKB+AvBCBdSVvGp
	TGNAgPXUUh7OHi92vfrlHSIChJzSP2rKT59J98aPm1v7ET9+pENhfMQ0Ruf6ZD8nfw1d0RjLBtd
	lSAg1OtxQnGnzufo89/JlVTEK5QmLb/xYwk1ko5WTCkFYma/1DCVhwU9LA2GqaLGsE5uV98uEQc
	udquQqe6DaIXgYXtb8jktXZa1NfCFpPBhxhytN/XHEC8VGEDGnXkRcpJkx1ZVqm/E9xhx354CyE
	m14
X-Received: by 2002:a05:6830:4424:b0:864:440e:dd47 with SMTP id 46e09a7af769-8645bfdc592mr1249536a34.22.1796946575130;
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:49:05 -0700
Subject: [PATCH v4 1/2] serial: 8250: calculate TX length before preparing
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
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-1-e955a693166c@gmail.com>
References: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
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


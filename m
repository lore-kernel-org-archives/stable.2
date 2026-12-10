Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946577;
	b=sn9GSNePG5FfbAAjNyDAdJ1JOVaNuyvFjcCz/80aDDIi+sU2W0Iu4xy+9kUyNf1b0lYB
	 EBDsefgRetIBi/A16zlMo7Vp9Xjr1M7icNoLrM1MM1ltdUULHE7Lkg1bF+UCIbGXl2Ees
	 8mQ1Vm4cJLlgH3IwhPjLuIOgvIQ7o0f/0i8gVoirF05IVfLESGBFXWpAgb3gtRjSwqkjl
	 HV1LWkIldZZjZLT3YFge+jASmQ37VKqDqtw/znGKCF1LWG0kAqQhdMuFKMNMtAvJ+eUaP
	 m5taQcuoZq6P5L3gUWx968FLt49qrosVoQgrn4wQ2wAqe/8Omsg5TP74xLAy9Nb6+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
	b=T9X98qxa8/usPtDNAm6HKWYSjldZHL/3WkzzO5y5kyyde3t7UkV8R4wnJu60V9AIXC6I
	 72Rsm8HCHgv262a6yuO0Dmf5Xts4e5F08wFuYJ3U7+gmo1IkmVfDPwj/302uTTkUVY22U
	 9HY/Hioyg33g+whEDw6BAtkpUlXvq5Zpx3bc2RY2K0j3SeTzCGePb8uhg81LAqYWqDq14
	 YukJBCAMxf/NyzVg5ltQ4vriAGJFsbhGZceC41d01a12jxYxImnsnQKMfq2kN0Usa/6si
	 Zb5I1x70h26yTPeeott1JfcRYb4rdpzy+0FCZxFiD+sib/0F4Js7dhW5MA/eSbB2rUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyARVUgM;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB4F606A684
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB4F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyARVUgM
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-847ac7ccd85so55974a34.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946576; x=1797551376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
        b=UyARVUgMo68wjJCTTmOwcTjDfV+FSFDeCI4sx2Ao9D/gZPMvE6RgkdA3iF53sU6pGR
         U5SYON/LDDtww/WeLBqEkVGCI14iLff+7iApabhbxT8fa5nmkeGWZMhMHgApBq+rVdbM
         W5kIoNU/Y1TIxxudVXAMFKp+/JLbABEsB/6OjO0hfwOMPP5QzYrB+fE3bYDwbmFENpWP
         DuxfywK/Rqz+YkYJt4Apj7nKdafvzIhJA1n4euEWmAti7Qw2vzEhH18Do2BONWxYwcbC
         RkT/GW9yJ2GnBMktNtDwsChE77eT9aeO1uvGEPa7+KESwNDOEc0Kc+zm2AyayDk0GL/Y
         fKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946576; x=1797551376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
        b=TDov9CAkmhC9M+ItkWpD4GihFoFQKY22IhHrITwkP1rlKRUcGyBgBa9//5db2/Ce7v
         PV3cYMd0DbziP0GycgxOOuPBpk07v6zmCA72VjImx+g52CUjbMtqi6iDefRkuw+lhWhO
         SRFMy2j2FVT6nn2znroU5WfSw6x7QlMpKGVCokqQgZ1yn9ftknSUkCg22h9BfNcawmdR
         so9iFwWs69a28TqG512Xyvgtdw/WotHmgx/kGp7ODT3+5WDtMFV2nnQ6lfT1cVBjNG6T
         n9/Yy01OIUF19xdT6XpTPebyAx8iP9yXWRaibB1H7hV8ZMEVgwXkNwaDW7JrMfXwB9Q6
         jeVw==
X-Forwarded-Encrypted: i=1; AL+hErG30TgmdtpWO/T/+v/lTiV+o8wzdzMbBaF2uJbysEVyC6zCEjA+IRHfcaIzT9bx143SEx0F6SU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XFmsFPc7fdaEQtxPRb91bJrEm4jU0SNTiYFSvDhRbAkR8Zrcg
	MfA1vd+uv4rKa2s6sGPZBDHyh7af176zLkPbmEQbwvtW0UHKLh2fd++a
X-Gm-Gg: AZFdTZfQkV5MlTCh9+PUnaQJ8XCASbvU6GiZxxTsPfNpyjdDzQwg20XqpZuraC+PW87
	n7OdjPyHE7EgT211G6fcDHk7Y7QYPC8w/3HCchCladUGPO1uft3Lma8olCTMJxiVCHCQsbkeMnn
	MSSRGIofsvfm+X0dezL2MPfAKlWkch1uGI3cRd+Rs8UKYIBxyevx9pbFbFVpx/u/EQ/HnEHOXaJ
	SBN2ceyi4afFdkRzTsqPKhtCZXzdeVli8lqbW9OqFj6ozFbp+/Qt6fbEZp2ssuqd89LXQuAX4D8
	TsPzvdI/dA/+fSaWqba+KMQg+iI36WI+1ZI2wjkNDPRc/zfC1CdO0QQ9OumMIx9tv5Etv3OqY39
	m7HBR/98bEkb2h5IwQ36Q+ws60NigSn/Zuq5XeCxZgkOQQddEigrCsE5YPJ8N913aTHY4hM3iOp
	yDNEs0h7vpwkbg5kyyOwkvqxziNosimO4euuLxvJN6WeYP/U9NJoEn0+t8jd51cK42WzC6aKMNv
	0ZkKy613EDFO9TYvoWOVujhK0sj4d+ZzQQJ1bLsNs7jMpM0C6Wj+wdbktkL5VjS05IGHQaMvow/
	VdeVTuWczrCRj/J3eF//pdbUSGLFWwqocgZr4mCx5T3R9goj42k245eKMq5AwwUBOxSQy+Pe890
	zDA1BUVddQBKgvA2pxFmVMGO60rCz+Dl9iODMHDnuw8O6ygFTej8rCeQtBizjtCYLeHG0BYDXz1
	nNh4Q6YIW4VfUkDv6i9wGuWNFfpbVtFv/xGJvxuLdw+mh0GK4WAAlW1nCNI3AY6CQZX5G26Mf08
	g0=
X-Received: by 2002:a05:6830:43a7:b0:85c:4897:f2fa with SMTP id 46e09a7af769-8645bf9e31dmr1373337a34.28.1796946575917;
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:49:06 -0700
Subject: [PATCH v4 2/2] serial: 8250: limit peripheral-controlled TX DMA to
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
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-2-e955a693166c@gmail.com>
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

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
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


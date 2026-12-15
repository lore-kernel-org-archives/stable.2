Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321655;
	b=R34FJxKJ81kKMlt2CLInpnxLOs3g6vGBI7Cs70OS6RmuqXl/JjEY0BVL3Xwdj0MhyYBf
	 Dca4QvngAfCwIP96nBYwR1W5Lpn9lhjL2gRQ0KEthiLnmvwrub+bzggwOOzoQexnoRJpX
	 8LP/p2IyCJv0j6SARHOrDlik1lN5ybK6dZmxBzDUpbe3hlJea/2vNLdKu/j+584NiOC/t
	 i8WorN1t0u20xrZUVxlVpB4DF31wa/FWagz3c7qwOnEML2TP1qF7gCi9I6/gWt2O+Kai+
	 hR9rlcUJQtyRv4L9q5gXaBTU0T8xcXIrsAJQQ2MOLCud4LBR32i6P5HZsMghNZ/dVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
	b=zELHxdQWkUAVkzEWWnmZAr7eEhgT94mLUzTMuty13/XdW9DGeD/pTKP3buhnmG8Bya3m
	 HbDzs9hqNmH5/nxc9GmacSlcXWEsaaHGhopNSxl3W2uDH8oE1tm23iXsPMeDvDsCeGXOz
	 mhtPH3k03ofc5HySHTkXNtnGI3J5FGbY9OLDzj6O7Rc4x3JPtUv4U21rnIbKTbpjVNIGk
	 LRx6YH6QMUa9+lczs3VN5BLCqeJLbpSAN1oXxnOA8/ymPcrL23/yeX7K8gbxC+NtFqAyv
	 Eg5jjnLxzE9TKtnSehq3uMh3OEMST0ZOjvFNo3IXbyYoq3YMjpfGLb0aODb1+0OriMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuSpxoEh;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC07B606A699
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC07B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuSpxoEh
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86448194350so220201a34.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321654; x=1797926454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
        b=OuSpxoEhHni1U3E6iVBlCX7xkywadtdlo6NxFVvxS7E3ZNA8YDCBwkSRKGCyIDxv2L
         yWCQu9Vy3C8rS+0lKGKl3yZwPZEKGkQ0RdtKrEHZlwLkXrbAYUdSWYP8cNsdeMrg22F2
         O/FKYWyCd4PpzenwO8CGG8ynlTZaocB3+g1wHb0zwd7mvdrqqxDb9Sjeqlg1Nqhr4WEw
         lYJejoZBGfLr4fgyZFhIkLZmNIGvPm/olkXwkr+WMrsBCkzsScep27BZgis0ONzojdGV
         uOqJC8WkVkhnPoIJnpaDss1V7ebpc9IEHj+IGCAhP8t5ghbG0IJtNI8p/t751f5TTnQX
         OHuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321654; x=1797926454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
        b=kXtYec9HYjKgaK3+th69EPvpp9aM7CLxqEuA/BOva+tARNP5u6ULtRsPtT8R5qsDJk
         mHbl991XhDoDGk4hxvAi5owMALBv/ItGCppN/liogsbaRcFBD9wECuJsjHYMFvNiMiUr
         2KnG66SXjbxb4xufJabOVi7IfM4cdX29L+ytSNGw/e093ElodwIyEYIZnfgNFr8O6rpQ
         mV54aG7SW7HqKSWxPWjX+AjAJJ7235aE+sUusmmT2wyrUkPBYKLbwdkSLvWMYouWscki
         toQNM9koW93vGXsk4PIgjx+oZtojqxGH6EsbgVB3eRTPr+G72uCHjbYMG2tvnPBCYf37
         NTkg==
X-Forwarded-Encrypted: i=1; AL+hErEGJnekDzVNHL6bAH5E2bbGvCaVFpKmjRs2ehxQpk/woHEy1hM/KZ3f/2ZStBhD4OlWPwnsgLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gGP4pRJpsqbqaaeSQgP7DMDucsMFiWDzxMKcXTRFcE0U/34I+
	GVkQANitQJSli6OooSsPO9XFWNo9rCVeV8BKLHExAnrY8+5p3nuzjOjO
X-Gm-Gg: AZFdTZekyM9KLB4n/hUqF2teCVzjM9HpE0wZLwJJA0SswzoFXJ6TK5gPqa0h+DQCTzL
	Zp4QWzN94BSf4erZZIIuXIsp9q+nyNLJfdGt7kSoDNF225IdI1Qmo8GXprMsDEhL8lObETU0Qw3
	2HsRgKHJNa/18C+uzLDZqSdByrE+PAw/teeKL32XCWNyPxAezkZYVghNBzJKmjbGQ/8ybzXVXZm
	KWVt45wrHwq6K7PaAnmpz4pnFVbNTEzY8XT+MY06sqYzVweVTCPeaXIFiAPqIsT/QoAwIhpllct
	6gr+sxwtffo16hgK3qqmuMV6lan1N2z2mCyt0gpUSDpvri2icziA6Ur10cnwvbJEd4dozhuh4VS
	5ZSuUiOiInAdWHhcQOmjRQTTcTLS3vXBO3JwyTNsfBnBmEthTDMGSFNE2WSDyh3jBnbfM3DlpS/
	JrM4uqgdFSCjUCmD8s15dlyJO5IYoH3qtFv28uRK5LAXL3r/Vu2nCxEvNsork4znOtmuAMOgs6T
	RaQEphO3GDtUIEPfdPFj5UtsVRG8R9oY2KE5m4tlAcuGSVDYEGSzC3WHrYk3BH5ZiXUTlbva02K
	eNt1Xr8lNe+jRXfoFbZ5VqZS3Gh0w7GcCujJYhCaOGpG7NY+uAZQrrdGwHYjvWrvMM+XaHuD7XG
	3C5PezLEzAuMyhhYpooSaov0SfDhdJPiBGxlea9Gt0RouWS28RjwDYZkPcO+fH1QNBLjAPD9uBh
	yI5HFQdE381PNz/54g4a2PHIXuQyTDqNXYQ2+V4xm9Yl/Sx6Oewylqy1uNoJNmniYJJCOPx6ttj
	z4i
X-Received: by 2002:a05:6820:c91:b0:71b:1324:ce4 with SMTP id 006d021491bc7-71c623b3e94mr8408581eaf.34.1797321653775;
        Tue, 15 Dec 2026 00:00:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:34 -0700
Subject: [PATCH 09/16] serial: 8250: calculate TX length before preparing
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-9-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
index 711d5e4c0ec8..f269fba5cae1 100644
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388015;
	b=Ospw4QTrutTKdq2dufBFaZPELe8u4E60eZInY2+dlvud0NvqfCIB2uEgBQ62/YZlbg43
	 Ik4GxyLorVkOvon66YrlYNfq5xKQXrEbp1+YnppttSxVM174RZzwQO5iLfuDl9Ldy3Mc2
	 0CH/+3M7rz/WXrqAaNjOsehXVLBpBOnLdz+xx8jMhwW9b1Vk9osanhn90ta46u21FpUwl
	 Ao9xQmHA7z5bFPQeNkD4YdtQMYvmXTeWHvxwwgBjIxFj4TXXloOubxoKo6Q+46ULPjYOA
	 VOKyxxEgoZdZ7ncxopGm5MTGesxz7hVGAm02ArNOBElYGk7EW5Re6hdI4/0FTJvRQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
	b=d28yvUy4HgD0pckfyl/o3UYAsqcL1H4rNZuJRR9hlIeD2/CY8oYIByCmQo/XBsiQ8LXS
	 FbeQdP5k7G0F6/21wMk0re/IKVfESt1PBUL+A09Av9ui5d9uHPGSlhrcEZTO9aeTOg9J5
	 EX0lh0KuY4ysqeerZlLFS/EiznCnxGjeCdcDO51g8V9To9GfZU0KX1zqYKaB1Vqre992Q
	 wQOF0CgyVedjMGi4QiATUzFilMO3kTtpb/S7paeBTT2vKs2ULnsbRVGOXmtsdj0NdINJo
	 ZSaVxpsLB2sSHYufua1fWabWzgz4Etv5QNbACXd5+zCXUXe22AxKQnPJoHAnXzR2ujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iDs/E1Ok";
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D733606A69F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D733606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDs/E1Ok
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71c60b5442fso888102eaf.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388014; x=1797992814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
        b=iDs/E1Okumqzmkc/9XpJe2bDzjWU0s+dteuv6QbE3H5xuTdjHcYs6bMSRAp/Fo+lGS
         d+XZdXLZSZOtiABqutd25UQ5wDGVEr1nDljCxLvAOn9bOC+9pMhIHfGcqqoTSh7yFYih
         Y7/d66s/l5l0J0T5NI/WtnVYezZ1dJUP7xLUsjjrWXmjTRZma6QcHkjCRf68ENMOG335
         m44UN1ls0qiaHbKcMLD3XYmFZz2LFBc9WRAwIo7i7oXO+zPtMbjeY3hGf4LmZwOYNVz/
         YaZ5Cd0Bqb0gZl7E3+7tCaUgKy7Gm7+G7RR8tccxhaHnaiu9tGeFasTzxuLR2ji1o8I/
         yYGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388014; x=1797992814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
        b=Q5cWz5X1fQxk9fP047I+5l+QccIHgNtX7yGUz2cptQxQZMCaiutptY1kTWgfh46thi
         UUDT1MIwdi5oAuWfWlyyolvLzAbBZYch2W0geXk34e4jutsepnBhcYrXJlcaTIZAXD5n
         GT1+KUjdsug2pjmpLdi1E0tYUufJUcMC8J/WayK6KA8qMjGfGkOehqEOxuLP3mFZRdTE
         2WSS2HenQVXrbe7l/BalglZLSnmecF32oPDd68xpfehJXiJl42ZHY94PdZS9jPQT9rrW
         B9CP4i/cELkxcvGeXPegA4DT7JSc8ASu0P5gLaG4EAqpzd+EPLmRA3Zar8Bdhskx49Rl
         aOzw==
X-Forwarded-Encrypted: i=1; AL+hErEdt6JPHcqcjnXI4o6DxWzm1O0UXUh15hgtSmPMZj9qOf9ortzIKJbUcg5gSHQHBi2KSmnyhhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEllwyPAnshaQBXdE7IoA5aYfwoUKyvdC8ee8LIJRBe6ZSRHfrF
	zIPYHTC9sxSyJOYkEMRIDgiqLA1xCB1oWv2zs7LMnk1vlrP4RMxERee5
X-Gm-Gg: AZFdTZceK7Cry2YqgR2R1uaKWpsPdD3lkw2z30c7a7Bmo52BTLmdMC2I7hIk5G9qQ0y
	gq0SR23nyMQng2PZbzBlpcFIqLKJ9iJafkaDCpvJ+RZ520QwtoPW72aZiWle7XVZHAP7LsTW8oB
	2p12VepptNtD2SZYBB3Y/kq2Y13RmYu5XvxupLrs3RgswrYkYsB6QtdnMcUkMwxuujXS3cTNKQZ
	2Ru1Nkc7qN2MVbBw5qABxWMBuTSXKoshQxgZKGsN0I7MEwcI+DX4pVzX9LYMeuia6REBl/4C82b
	ESpcpCHWNjOBbBdl4Pc96uYeQcVK2cWfVaVv40I5L6r6deWVSkrzATYj7drtcMsllFRnnuknYwO
	aLoZMhFuXFgNqfFLmSSQD3EuKfAqSuxweC1HrJss+OlJDSL+9/PlVPdBsde3heM2hu6YdUSqaHo
	ZdbDFVg3zvnYtttpxGWu3EG03DV7skgJpOMj3RC6gypYSxy510K9I/BNSNypXkSzzJj64c3FBck
	FPswopWDYuHrnWaPiy6ABLuEV8wuvFvLmtdg4vmpe6IvwHWbPU/B0BhKjVuny4RVnWqE35MAIxb
	rDCBAa1eHuzgmp2CTvDUCQUFaPp0KjpAcEJDCTvU1x/GLEi2O8Trmla5MS4+RGtOvofsNGUjbUJ
	pLEiTSdi/FQNE1LFqmNapLZzdpJ0O7lQni993SmrqVpoHUVC+d2xmbulmX4sffZY0EWzDgyexEZ
	jLzG88Yu+z4qbredluci948GIxdb8PiMk8rIzF6qQGNzlcIebMBhoS43AXVFuaGwOlyOPkesT6/
	bU=
X-Received: by 2002:a05:6820:629:b0:71d:ff53:21b with SMTP id 006d021491bc7-71f6aac1eacmr1280614eaf.59.1797388014198;
        Tue, 15 Dec 2026 18:26:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:43 -0700
Subject: [PATCH v2 06/16] serial: 8250_mid: lock RX DMA timeout flushing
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-6-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>
X-Mailer: b4 0.17-dev

The Tangier and Denverton DMA timeout handlers call
serial8250_rx_dma_flush() without holding the UART port lock. The helper
pauses the transfer, copies received data, updates RX state and terminates
the channel. The DMA completion callback accesses the same state under the
port lock, so it can race an unlocked timeout flush. The IRQ-chain lock
held by serial8250_interrupt() does not serialize the completion callback.

Take the port lock around each timeout flush. Release it before handling
the UART interrupt, since serial8250_handle_irq() acquires the port lock
itself.

Fixes: 692aa1905679 ("serial: 8250_mid: Read RX buffer on RX DMA timeout for DNV")
Fixes: 4831e0d9054c ("serial: 8250_mid: handle interrupt correctly in DMA case")
Cc: stable@vger.kernel.org
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mid.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mid.c b/drivers/tty/serial/8250/8250_mid.c
index b6820fad12bb..4be4eafcaade 100644
--- a/drivers/tty/serial/8250/8250_mid.c
+++ b/drivers/tty/serial/8250/8250_mid.c
@@ -94,7 +94,8 @@ static int tng_handle_irq(struct uart_port *p)
 	/* Rx DMA */
 	err = hsu_dma_get_status(chip, mid->dma_index * 2 + 1, &status);
 	if (err > 0) {
-		serial8250_rx_dma_flush(up);
+		scoped_guard(uart_port_lock_irqsave, p)
+			serial8250_rx_dma_flush(up);
 		ret |= 1;
 	} else if (err == 0)
 		ret |= hsu_dma_do_irq(chip, mid->dma_index * 2 + 1, status);
@@ -148,7 +149,8 @@ static int dnv_handle_irq(struct uart_port *p)
 	if (fisr & BIT(2)) {
 		err = hsu_dma_get_status(&mid->dma_chip, 1, &status);
 		if (err > 0) {
-			serial8250_rx_dma_flush(up);
+			scoped_guard(uart_port_lock_irqsave, p)
+				serial8250_rx_dma_flush(up);
 			ret |= 1;
 		} else if (err == 0)
 			ret |= hsu_dma_do_irq(&mid->dma_chip, 1, status);

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321651;
	b=xLd8mtWYhPwT8CtTZeyQB5S5DBt7Z0cw9cKdgvNu/CxgclZjDoTREauo7bmum/92LIQ9
	 5JaX0HWVBRBcAV4VWf81YNgXiR2uK6/9kuenDyxYwJUAVrqt+E5EcWn7ctQyQzIftYkIv
	 N9pdqlcx5XLalB2r+UtpRkho5h5TNAgaQddphdmgWnVtrGAHCKksbxpXlEEfuI4M4s2OA
	 ldaTk4o3VDCUDTCdpFuE8tesbnFs3AuGLKY976hRsi/kMJuOYZgQF5bcK8asc9gPz2WS2
	 IHDc0v9kiTVjD9ncaAWHQWxDDgUm4zIMyCbLvbFeF4XktqcfdT+RYRRUy9yZcSl2Gbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
	b=wvGMNpEABrgNd0FvdZa1MiO8MkWziLfA1Gj5X6ArqlOJuWaO4FuZdqNPR+DvBI2rnMOD
	 XzKjHr7LmLIWO46cuvKIBTVHupIb4maLI/OEjbnx/BryXDimxvpsVxJMW43xuG6vhE4f0
	 ElmBDRGu2r8D4a5m791o+vMcvDSCDweCNpuieGZOuZwQG7GuZNG9bl3VcWEeHhD66Cho+
	 sgfZt0CObo9yZsYYlX/sZbKLE4ut/PN/63FnClZ268omauWa+SMfLKVKINAypJK9SrlUO
	 uYF0WfmmKU9kj+LD2rNpyaf8wIq7Cmeo2NEqfcS6OouC4LPMroweVP0RMp2MI7QPX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxgpWY5x;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32914606A682
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32914606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxgpWY5x
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71dfaafb909so208692eaf.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321650; x=1797926450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
        b=MxgpWY5x7d0TvS5YbZucz/QT4uUR4/4nE2ZQJBCBILH3dn43NaazrZM7lmzsdQZTuV
         lTuHGKBlvLrFVFdEE1g7mB9cwRRvYwqf+Wbt8IAc6byOSWT2dJ64XZjGKVvVVSVBASRp
         aPpRdFbA8saFJojFezaH0/djAqzk+NSao9RLOxVQk7oLp/58LfVL+xtrbguN3vZ/dwUJ
         0zt05trshlGCddA/jq+VfA4WJtda+P15y0XmRLMaP924hE76evgSvGs54LTiiTtkF3j5
         E2jrlkJ/wRN0tDDxqLZ/R9iMIV88EJ2TePKrfmDPXtrITXdPH11gcn+6sLQizCzKnlEB
         9a+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321650; x=1797926450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
        b=F97ehMliyjPR+RAJVRAjlL0XDIYsx5KY4O9bXYIyH6WhsKNqqo0IGiJZ2cKENQmcBf
         1IGA8wnGwhpoGw5WNHLKBuZAnE53pKp4EgB2Mnp78OCS+30jvagWnJfDRrDbxF1CH6Mf
         esMvD2HgO/PUUtzGUZ55sx1byphgV7L66AarqJh3ENxA1y3j9a3+vUwkOncqLGkNVDSt
         6VehprwelY1ejYfIyWgLwsInSS1Z7wYM8xs/sLGrUTSLyIZcVDJLebUZpISItAv5Cce+
         pYhTf3fz8KZ6iUSsdE3kl4ZwM0zbygmCJ0pPEc+21LmYxRVjuviHfVsOctq3oBnReMEK
         7ocQ==
X-Forwarded-Encrypted: i=1; AL+hErFojM4aWGnsM5K4EoBPOtrh3CdNCWAT67Ninpc6VVQqhbsilMK7+eJA0WrFKoFUFwn71MU6FFE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1Me/Mhf+6OEisK7Pq+QZ7JI3f100X8ePR76mTdxDMme2tjXRA
	fE7YwA4zNpna6wdWyoxqPboj79i82X95kmU9XxIv7N8XIzINhgIq00AE
X-Gm-Gg: AZFdTZerO8CQO53Nj261revbyKXhOcFXcY7oh7l5qY8EF90LL/w1kIPDNVPxd5P+AvJ
	qK+ffcQuaeJsCkf2WkTJoKzDG42MVIKQxMjEXJt2xpatY2og7Sb0TVdNAV/219ByxFsPnrdhW/V
	/cVAUJSCft3E6jnZjwsGhn7sX0dvBLxiYK0KEH4ezwH6FvYNg6ioEKAVUFfVmC1eJMkn4jAAVhx
	LxXoWKr1U/tSSCF/1gJ6fWWCsD7e94wzndwiRTxKW7y7x1MJGi+hH9CjU4dBYbt1DLYHzHbUcIF
	WIdmOYaBoc+/4ol8RSQ8TmUJAy20G8sdy9+fFVOXYChm1jRZW+IdnQ4vIGKhPmUhojN9MYkLCvq
	4lQGDzf4n799vaObTC/0BybapyEhMDARJefgTomgmctVQESNWUxnIUdkmPKYY+NEH11zBQBch3O
	vjTNzkB1qS1KWm2ly4Au283FEU563oaAte/CgQnivqFun5pz+Ip6glY/7nfOKE7rn/a4wp0ClkP
	UZo+NcnBJXcA5QdhCNgtlGeVWJlN4GR7MpRsLRsbjNCtyzQnnNLzAdYDcYrWXRDBAETirgLIwrq
	wbwpTGV0iSmjwoTc1XDPTxeHj6yPfeB7aCjAx4VTB0EazzcX2/XA7tofqCZkKcnxjZqmyy7BIwG
	YjK86dQHBIqYQ+DIeAbrk/1fnaIGu8biv8wMpysMWZhtBEJ7hl780vtGSJ0UU5kHbtKyD5/aSgn
	Ne2pu5SHCDQMWBWL9WYU5B68vqSDP3IHLc19VHyrNoRUohP/H8eqZd6lsL6h8WXod70wC69HUek
	OuJ1zoEWIMBglHqvF8KMRDw7Q==
X-Received: by 2002:a4a:d559:0:b0:71b:51b:368 with SMTP id 006d021491bc7-71dfa0fc6c2mr798920eaf.31.1797321649849;
        Tue, 15 Dec 2026 00:00:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:31 -0700
Subject: [PATCH 06/16] serial: 8250_mid: lock RX DMA timeout flushing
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-6-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
index df721418e97e..81a1081abfdd 100644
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


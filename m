Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210208;
	b=W0URK+3MMEEQmMQ+g1Tpg2UPcUk9nN9Ow4OLk+r6LE7C9YFvllIzd/45IEkUkgY2j+Ju
	 RnrR9iHgy55U1H3iADFiczr8482y2UH0Yb1uAHUXnO5RS71QZk5pMW+3RW24A/6taQp0C
	 d8+oYmewqGb750omOqX7WekYI4T6A7N0lE7XpVSLp1Py84OxvNnF5K+L8Ust+v3GqfJrj
	 TLwDVTBciBQ/0uvpB28K/j6AiuFcqpSNaWjJ4PzytXJKiYsa1gIKA9SnBfpS3N5U6vRlI
	 vKXWuWpyxo9+rb7ulEfT013jLkjwzu8fb2bqBBSNJbgXQMs/wmbdH8l/ABPn7ojUI8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmQWhIIOZKQ5bQDrmxfJ3YV5oix/4CWCoDL5uSQ1/Mc=;
	b=bXCGnHlrIlzIAxOpEK4dL/X974g8D0a07AmjEg53QC4zxluHlo8A64A0ZLPGAR3rRtpU
	 t0NQonf3mB3GLRt9EfQGGaVQkhNh9Ri8AtLcdAqmVU4V9KudNytbZFL9HVbqHYMa61zfz
	 qbVTS4uMpCOM2119X9JA3ULkWdAyNvRXhMmytJYWgPS1s1I9lYslMdxyBia19e+YavpcY
	 xFIDOBTVsr3EGWLm6zdkaGXNPlZx/lXxdPj4W+CwzoeTUv/th/8mWfw1qpO+y+OJmSCgO
	 bZO7md1gshCJHpyXORHMcZiZ/T+v3e5Nj43efJh+JACgqUumBqM9pWJONJg1ygccB9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clfO734B;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB53F606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB53F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clfO734B
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8630945f8f.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210206; x=1796815006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmQWhIIOZKQ5bQDrmxfJ3YV5oix/4CWCoDL5uSQ1/Mc=;
        b=clfO734BUyC34KaJ1vKyoL0kHOHK3RWGWeDhXRjLKB5aVJbQ1YwgHbiXQvCyzY2Pnu
         gAAaFUXeNTI3drieyLFJnRS8od2yhqCBgV02Yf2MfL8IAyFhqI/JExVte8/GLnrGQbha
         j6cTHiE1nrloBbYx2eZYsmFAyM+LXR+ubIZb0/QxvaIMZpZq8RhIdlWBS4tBclQMEoaY
         oOVS7bymayibg1me0MUz3/RaJ4n5wwqkBuvN7K8KTlspvsEHvGAmXnE5PhL4nyb3n2od
         ks9o7yHyXBIq4wWmklx4It812G8Ag9LgEAx/sSdTtp01vJ5/92psTXKHL2M/pR/XqaQh
         Gp7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210206; x=1796815006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmQWhIIOZKQ5bQDrmxfJ3YV5oix/4CWCoDL5uSQ1/Mc=;
        b=xR/WjJRkGNZzgAW9U/okPCpG4jOpfGHADLg2dlBG3uhwtXsRGFDi7UC5gncuGXAwLw
         pg8DS26Q0hfrIp7QL06vZl1HU2YxVKkySGw1koE9t6tAtm0MFR7CBX5ZujHT1aOEjtnK
         hTAPQ2xMXKqHIP6J4HR9toUG102OG+MUADv1Ux8YIGtEaS5O6raBfi6M10guRV76GBXw
         t445uHIxNGgPxIfPK2Qg7zgSsKmA9fZ0uNWIXch4I94uBYgo0BocSnQySBbWdks6sd4z
         JQzd/yO9kGcTlZCN7MvJ1PLPmFh7Cr1kNAxM0lSD/L/uJ/ZEz+LQng932/2xajE/Eizi
         8ZmA==
X-Forwarded-Encrypted: i=1; AL+hErEUmz+iflgw/eIAX106i/3umlWPLtz+PvkNE3WJvMFeObe9pY/XfVgE38cAMTbo96vPbzNJffw=@vger.kernel.org
X-Gm-Message-State: APuU4Z85FKriEUbFMQJfUpcwXM+B8lTu/p26VW8S6pRBND08kQrvTCLN
	Gp1e8cAPSrvEWm8Jw3SCUnbT7CK6AYitn6rpQa6pItK1kUZF2A/KRxLX
X-Gm-Gg: AZFdTZfsSg4QrXzQmsDMsAQXo2qg0yExCb0PpE5dFt4x8T1m6vL+0zBdhj6TeaJWUr/
	fki5Lh1gB67w8BPcFCNeR82UgVJozjyE0y07d8p0TxO1Tlz4N6Y08EcQ9616JI+NFdEIa2H3zsh
	pka1ZWk+vcJU4++BJNOmX11MgDdWVrjpgHG3vPEIbFEgFgICcb0mJLEuQv8AbZHRC8Tsk1O1J5K
	agOGsh4AfnKtjYfShnEcWfr7E5jqK+3zzMx04Q9ae6v55kIzPXVDfImNkUu058RhOjcFtZHd2RN
	qo/OzncyQBmutW6WhSlaqhYJXGVNEX+k6Uva5uGj1x5d7MHeN4af+je3czBCnPSQ5y4SGlrT7ch
	7LiNT+ARMrJ6CroaF1nKJyycrSvCgUT12sE5Mdoplf51rv58juhuSIems7m5FGM79NckFU5BTBK
	mQgq779sdV5j3RkscuL8TW+MIrHBabjCR4UoYCEuNpn03Y+bZFJ7qr1Jv07Of11t/IUqlqbrIsb
	TRxdHBJ4GLoWCKame1bPoWUgtpbqNX8KzooqXRQhtrpN77NYJSsyHxc0zWpd5/pa12pKhWRPn/J
	dZEOajep0hAuH3Z+y4LiQFFK2EOiJeSdumneoKKDKgGUBNr23dzwtj+Xwlk6oy2mwDnMzTjsq04
	4iTm4zSfI
X-Received: by 2002:a05:6000:40e0:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4b85cccefccmr49699429f8f.51.1796210205861;
        Wed, 02 Dec 2026 03:16:45 -0800 (PST)
Received: from PC-2635.irisgmbh.local (i577B6E91.versanet.de. [87.123.110.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm75205111f8f.37.2026.12.02.03.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:16:45 -0800 (PST)
From: Michael Glembotzki <m.glembo@gmail.com>
X-Google-Original-From: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	s.hauer@pengutronix.de,
	Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>,
	stable@vger.kernel.org
Subject: [PATCH] serial: imx: stop TX-ready interrupt storm on idle port
Date: Wed,  2 Dec 2026 12:15:27 +0100
Message-ID: <20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On i.MX8MP, watchdog diagnostics captured repeated UART TX-ready
interrupts with tx_state OFF, an empty transmit buffer and no pending
x_char. The normal transmit handler calls imx_uart_stop_tx(), but that
function returns early when the state is OFF without clearing
UCR1_TRDYEN. The still-asserted interrupt can starve the CPU and prevent
the watchdog from being serviced.

When this precise idle condition is observed in the interrupt handler,
clear TRDYEN and continue the normal handler. Keep UART and RX enabled;
subsequent transmission can enable TX-ready interrupts through the
regular TX path. Do not change behavior when characters are pending.

The origin of the inconsistent state is not yet known. This change
addresses the observed interrupt loop, not the initial state mismatch.

Cc: stable@vger.kernel.org
Signed-off-by: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
---

Tested on i.MX8MP hardware with an NXP-based Linux 6.6.161 kernel.
The mainline adaptation was compile-tested for ARM64, including
console support, but has not been runtime-tested.
 
For a 6.6 backport, the transmit-buffer check needs to use
uart_circ_empty(&sport->port.state->xmit) instead of
kfifo_is_empty(&sport->port.state->port.xmit_fifo).

 drivers/tty/serial/imx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/tty/serial/imx.c b/drivers/tty/serial/imx.c
index 0831bd5..258e03b 100644
--- a/drivers/tty/serial/imx.c
+++ b/drivers/tty/serial/imx.c
@@ -1038,6 +1038,14 @@ static irqreturn_t imx_uart_int(int irq, void *dev_id)
 	}
 
 	if ((usr1 & USR1_TRDY) || (usr2 & USR2_TXDC)) {
+		/* An idle transmitter must not keep firing a ready interrupt. */
+		if ((usr1 & USR1_TRDY) && sport->tx_state == OFF &&
+		    !sport->port.x_char &&
+		    kfifo_is_empty(&sport->port.state->port.xmit_fifo)) {
+			u32 current_ucr1 = imx_uart_readl(sport, UCR1);
+
+			imx_uart_writel(sport, current_ucr1 & ~UCR1_TRDYEN, UCR1);
+		}
 		imx_uart_transmit_buffer(sport);
 		ret = IRQ_HANDLED;
 	}
-- 
2.56.1

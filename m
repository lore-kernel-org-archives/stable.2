Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229297;
	b=Ez9gIk+a7UHxHhtG1wo0K1ctFhr5fEY7k0IhZV7Mipo4cs23ROdrK00QW+yXeYwV+gM0
	 WN3R4bG8PG/Vr2Olniu5Xr0EUcU/6s8cNl4nq2WaNcq2kR2mGjNvWWoAun5YjqZjPzqmD
	 ++on97NOsNR/9RAH0Vs3mH820XUTNoAG+BRloYX8BUP/LSukMxr6r5bUJ1DSotvxVIYUc
	 EpDbZvXV807m1oqQCJq7IfvtWctWW4KUu1qs/lMI7lRGwLnLzdtEvE7ailtU+rnZYhQye
	 a+66ZJWG0Ma6/F+r5/jp1ynD4CwkyPeyFHxEh85s+HMfXosYQUzIzNSup/zoblXo35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MCslCcYXS624EIlYPleShi3LEPIu5A24uMvuCKnSpfc=;
	b=PfHkV+qCUpGQTiSp3kpnsEHSIkI3ImGRpgAYLti99kb7reMyz521OKTQJ5RNQPRu0QjL
	 PQD0+PhyBKDar9r6AQbNb/G+BRob4SrOAl5Iwv20KtOageXC7vSyGBifdhDelJtWACVRe
	 4Md6EKA9invWQldWkB9w/4j9c1Qel7sCHIhTYFmxPK9qBLyGCgDhJ+zi+ernY9kIp5O3r
	 /9BKiu7QLqjf3j6oAoPPHTeFEXNRyu/IbfVgcd88cTUU7rv6iRKUFU49v8w7h1PLYt62D
	 Yarj0zRUQsNAv9YiTxGgAIp9kovOQORNRzvIJpkaSm+Z31l5C4ls1c8fxnPJ9BqIW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yjs1O2hT;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56A5606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yjs1O2hT
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491971ac844so11583669f8f.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229295; x=1796834095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCslCcYXS624EIlYPleShi3LEPIu5A24uMvuCKnSpfc=;
        b=Yjs1O2hT3oDDoLRQRMXO02Lq2YQa2m9g/cpJ00heEibiMvuHY8dt651hOYUVFvxcV/
         TWOXdr+8NX4ctRrK6+pPx/ufz+RBGdBepgxmx3UEjep141VJXgd3UgwHf7nTKuN97JE0
         VvlAduCQwOeUuvkkxde0a9Z4FmdU8Bk+RSnX6h8rLw+br23D59GPimWqCAru/YinDUo9
         5rgTBSayyPRqAGx6hFRbE0QAYW/LEYokvvprOveVTJbjY2V5eYAqN0BuiqgPXrIHkKng
         12/lurh0DRwuTxqvbiTXEtznUmqndk71F27EZR/9df8ijHtJkKSrbmrXWf45k3DxcBAP
         65Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229295; x=1796834095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCslCcYXS624EIlYPleShi3LEPIu5A24uMvuCKnSpfc=;
        b=nQz0dQd0LyOYcnXHLNnlPne4kh9uwoFaUobuC3Y12yFKYlXJcrmzFxUrP9nD7sxPaz
         vA0hJFlzY+i8HnS5kJJDP9V0UPtT56xcJlFpF9gl4afMnfNCz3eVOZEXXZTJzLE0/rxj
         CGjnPiik3pDluyKUGL0N8HzRG2odGg55z1gPc8Mc1IjxupVcgld3HrtLlDAfO7aqP+9U
         O9cyDktb/PyQDNFOBV4yllJBLd+z35Oaa87uXocVg7u7bWSwJEKagvP49V5lbTMV8PJt
         bKOlTCjyGUhPasLfwNb+beuaSQE1wa0hmxyekJ3U9hIAWZhHbAj+apCacBj3EIJ0AGtF
         AbDg==
X-Forwarded-Encrypted: i=1; AL+hErFG8M8cLORcpQ0oltOmXcXD8hxz/Ui+Ell3qSUwFSyb7/ChOgAgZAYHP/Sw/sHLTTVb1J8OyTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UoCe1Ygdn9iIVZw2GNQvcM/RauvcZ4IY3OzSgeqbLigqfku6l
	WRGskCfysx9ouTd0WTkcMUFoI3IfUvZh67jLyijGRatZJyqhqdNLQIo3Rs0T9A==
X-Gm-Gg: AZFdTZdHoE3jA+FC/kL7YtsKaj/R0MzCIGjhmX0sCDUKRLGe0jfBXECmHnj9Vg8qVaY
	5Ds/lyqjiw3xvOG//pWFiXesdar24qenp3zPUAuSFHr93tYKDlXrljxxJtkamlADYUdJrPwnwpR
	Xyok4Q76jOsPQOys2+BeIv6zpkEaHJTp5DLnLXUkAzuy2QkxEpOWGF1Iawatptlx7WGqtOBYe5X
	FFZaP1N1HKksyCgwBGkj16TV87WxTNB0gUXBfaMEhDQt0sFzpNjxznett/VufNtRXYIWuOBXuRH
	SyIIfVY2wHeAgrs6m3Pa3hdxmoVTpZbVrDTmKGw9xFyALFumf4iF4APYK1IYVSc5b6GZ6AQAFci
	IEvube0ymiNOTfkNaVTMj8bHOjALX+R8EtvDG1Kl8WvIQ/DVTt8scHmhFOav7xMKTkDwYHGmf3L
	2hYuRhLIxLKgJHwfYR/MgM/ky/zyb+zVrVgr5ztDYxpMiE3AgQHcs8+LMkgrjrsGOGMMaKEP+gc
	oO9MNSsX0QcaEMkUikn8WNtPSCmvi7jp0veQ3bORV13irAQ2kkpLowH37Tmh8gh0UnzUz94eB6C
	HhTMfWXXfoErOGAkZIvFGj7jWq/2lFwzP+8R2Uwblj3lfdhh2Mrc6z6imIowpKnSNeQIn2eqkBt
	uw6fWf7Jk
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr91356329f8f.53.1796229295114;
        Wed, 02 Dec 2026 08:34:55 -0800 (PST)
Received: from PC-2635.irisgmbh.local (i577B6E91.versanet.de. [87.123.110.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm74460383f8f.17.2026.12.02.08.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:34:54 -0800 (PST)
From: Michael Glembotzki <m.glembo@gmail.com>
X-Google-Original-From: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	s.hauer@pengutronix.de,
	stable@vger.kernel.org,
	Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
Subject: [PATCH v2] serial: imx: disable TX interrupts when already stopped
Date: Wed,  2 Dec 2026 17:34:25 +0100
Message-ID: <20261202163424.698658-2-Michael.Glembotzki@iris-sensing.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com>
References: <20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com>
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
UCR1_TRDYEN or UCR4_TCEN. A still-enabled TX interrupt can starve the CPU
and prevent the watchdog from being serviced.

Clear both TX interrupt enable bits before returning from the OFF branch
of imx_uart_stop_tx(). This also handles stopped transmission with data
still queued, a buffer drained by the transmit handler, and platforms
using a separate TX interrupt handler. Keep the existing DMA and RS485
handling for other TX states unchanged.

UART and RX remain enabled. Subsequent transmission can enable TX
interrupts again through the normal start path.

The origin of the inconsistent state is not yet known. This change
addresses the observed interrupt loop, not the initial state mismatch.

Fixes: cb1a60923609 ("serial: imx: implement rts delaying for rs485")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
---

Runtime-tested on i.MX8MP hardware with an NXP-based Linux 6.6.161
kernel. Mainline has not been runtime-tested.

Changes in v2:
- Disable TRDYEN and TCEN in the OFF branch of imx_uart_stop_tx()
  instead of handling only an empty buffer in the combined IRQ handler.
- Add the Fixes tag for the commit introducing the early return.

v1: https://lore.kernel.org/linux-serial/20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com/

 drivers/tty/serial/imx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/imx.c b/drivers/tty/serial/imx.c
--- a/drivers/tty/serial/imx.c
+++ b/drivers/tty/serial/imx.c
@@ -415,8 +415,15 @@ static void imx_uart_stop_tx(struct uart_port *port)
 	struct imx_port *sport = to_imx_port(port);
 	u32 ucr1, ucr4, usr2;
 
-	if (sport->tx_state == OFF)
+	if (sport->tx_state == OFF) {
+		/* Disable stale TX interrupts even when already stopped. */
+		ucr1 = imx_uart_readl(sport, UCR1);
+		imx_uart_writel(sport, ucr1 & ~UCR1_TRDYEN, UCR1);
+
+		ucr4 = imx_uart_readl(sport, UCR4);
+		imx_uart_writel(sport, ucr4 & ~UCR4_TCEN, UCR4);
 		return;
+	}
 
 	/*
 	 * We are maybe in the SMP context, so if the DMA TX thread is running
-- 
2.56.1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435360;
	b=KXVVKTTo9u/AzRsLmmZuwBCJ0r9avr/0+Er1ZRjZjLv3e5yDH4/nmbR6mWtaSsFgpwUZ
	 Q/aSdJY6UmCA9HMm7DBocIs7TBERrxOegyXkcHsLN6xlNKckxxkS67UqMhyXms+ziqqrY
	 gCE3TomRPtOeDGG0qk7Hx7Surv7kk8MVqJ/UtxImYKi89zd+7rQo7WdI0CcGyWanMciF3
	 2HZtcEKa8yFslozjP6KRemtoM4UwknjxUw/VIJsnkTDOhLOHiZaojg3q/V1MtEQUVulwl
	 BRF/vkCIn+5H7l5wMxgFmfNxB3ba+s8wSMSF/8rVfZ2ZhvOheQPfA4UPTp81l7QCIMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+NLcAVkBFbvVWqGa7IyPpcsTEpEmDPtkSJRsDx/RJUU=;
	b=DxC8ler4PjizzAXf9e9kFfY2ReyNS4gy8w6P1sWRgNY/ZX21bQBncWSTXKtmJ1qsXxBs
	 vWV0DduW5QtkHfdUWGIymRRZst8ZkLPFJD9ZYlPzCs+ele10qFkJVmD+Jpkquu89oEoWF
	 /zQ7NB8abXrsFsoRR86KN0v8TBoanXAUpVVKx8McaopN7lnMK3R2p4aB4Z6jgvELCcmFL
	 KoAfz6HfWhb0UGtdy2DFi/8OxMu5bja5ZM1SffJrJvLeKGI2BNdtXS+MHp0PLLRg31a2D
	 kzdLpFK3vX9hm+xthJTOLS6sLDsGmoONKq0xC7hivYTdedUNzM8a/0RcMK1OYJq0rAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZdQqU3x;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CB9606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CB9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZdQqU3x
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1336035f8f.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435358; x=1798040158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+NLcAVkBFbvVWqGa7IyPpcsTEpEmDPtkSJRsDx/RJUU=;
        b=yZdQqU3xNjbtnnunCZ2wjtWd6N9zj+Wz13D4ZL6MdCvuWd6JThdZoVe2tSJI/PBgLE
         ZweJjuxgOSSgDFjXLbp9DZtH+PXRZ/HABSx9XafZqiMSX+fQPABAcZLI2uzgOgsttOMx
         plp+vM9S4XBsYNBcaBIRpA6q4AMa6q7EoLPQDJRpuQHAsrv3BIsXZTDJki/0+HCWFOgo
         8SzsNDFKCeoPyfjhBmcenmymLLqADoThN8v3VHxuVxqQ2GtYvce1iL4+RcMNk5Ku/Eph
         CFj7agjS0AHJD64mYDEFenyw+oSbGWdvNmzPwOBOVx1GbtOsvEEHc7sw3KiRM26sacY/
         Vylw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435358; x=1798040158;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NLcAVkBFbvVWqGa7IyPpcsTEpEmDPtkSJRsDx/RJUU=;
        b=eg5TPiNcbE1v4fl4FLYnbisXknV+i8vd4KnoIBXF0TNzvgoS8I7Gdo+v2pQmr4mG5Y
         Im8BApYyaTQXVt8EFBl3Z/mDPOp0xAAw8XVQXVaWnxJ5BHl+aRbOfL2TbyySBSHR6cgg
         diXMD7s+Ky6dm0FfOlVpPvrrEkZQ18x1M0XqO5miVyZa2nfyd2YC298oFR2Rp06g2820
         Cx/ckv79dX8fNXJ7KUnsekDk0ibdbUW0nHbG8mF6O0ehLAMBwUrfVWgNlhien1Pz7do9
         FvyfKQltrqBCbPEN1rjwScu+roTAShWsbMMr20V9QrysY3pWV0fq//+XGLq//GGC9FLf
         LV3g==
X-Forwarded-Encrypted: i=1; AL+hErGnEHFlzXH2nMHBrfRkAbJAM2Jrcoe+8JgIs0tVmkv14jmcS5GpuuQ1NzqE/0wN/XUElV+cpIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFukjUCuOeIiCLh+wcd+ssvoJjZLNDUZe2WPgs7iMitAZ80sYGi
	gCPfelgNbPumi7EMIs2bJzYTm9e2hGWXnG4NXVO+A2DQiH3GYG+Ivh7S
X-Gm-Gg: AZFdTZeL9CP/ySON/d5Cg0VKF2kHc9KeZeI2Gcu9tG829R7bu5uhfLQy50k78t6V+cx
	TS8KWVYqAQMXu3Rs/5aGvs12rT8e71CYUW0WjSz1bU+l0/6gYhsj5usq41+GGriiCLoHBMwhf2A
	AduRS3+x0VUbalzu2CYixfj4V1wTUYwIH3c6MZPxtH308HCLTlhjdl7/izTAsh6KvAlDHg5bc4p
	y49AVgDmcAPTyTQYwEBuIPkA0Ojmtl1xzglOjzJZR8+aZsDQ4B86dZjhPCy1VepuP1/NWzIB7Vl
	ER211wR2p5tFYFt8frtoqu8wqJ59xt9FME00AN0/6Nimw0s8FndERBEOoRdbOrib4QElG3+nDtj
	qgSfQzdXEt6lY4SlpyPJs3Co+KHytimLITlyRAO62TGV5WORyeFQU2qtbzkZzH7AbIaDlZiu3ec
	MJM7sHG42Xh607QfIm+voQLqmDyK/rtcAtO2zP5bCHzZX/aqLJdn9yp6I3ifH/s3XVJPUfYdvTR
	QBKaErufkauj2DM8c2bZ5dQx0umFl0+/NiPDvWnNOsV7WYXlwZ12Miewwc93XBUXs7R+pQTfMNF
	q/q4vlvZkh5/0iUCsKKOo3+V3EN3Q+ohPxqcNY+oJF6y/LPbwwNijuQMY7tgWECTvmTE/x1Q
X-Received: by 2002:a05:6000:4503:b0:4eb:248a:67a with SMTP id ffacd0b85a97d-4eb248a0964mr2072235f8f.8.1797435357998;
        Wed, 16 Dec 2026 07:35:57 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm1285211f8f.25.2026.12.16.07.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:35:57 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 16:35:55 +0100
Message-ID: <20261216153555.3036905-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The driver sets some capabilities, and autoconfig() does not probe for
them:

- UART_CAP_RPM
- UART_CAP_IRDA
- UART_CAP_MINI
- UART_CAP_NOTEMT

autoconfig() clears the capabilities and sets only the ones of the
detected port type, so it drops these bits. No warning is printed, as
the warning compares the detected bits against the expected ones.

autoconfig() runs at registration when the port type is not fixed. It
also runs on ports with a fixed type on TIOCSERCONFIG, as
uart_do_autoconfig() always asks for UART_CONFIG_TYPE. Today:

- At registration, DesignWare UARTs whose CPR reads 0 or reports no
  FIFO lose UART_CAP_NOTEMT. With SIR and no FIFO in CPR, they also
  lose UART_CAP_IRDA.
- On TIOCSERCONFIG, the BCM2835 mini UART loses UART_CAP_MINI, the
  Microchip Core16550 loses UART_CAP_NOTEMT, and DesignWare UARTs lose
  UART_CAP_NOTEMT and UART_CAP_IRDA.

UART_CAP_NOTEMT tells the em485 code that the UART has no interrupt
when the shift register is empty. The em485 code then stops the
transmission on a timer, one frame after the FIFO is empty. Without
the flag, __stop_tx() waits for a TEMT interrupt that never comes. RTS
stays asserted after the first transmission and later writes block.
On the Allwinner T113-S3 this keeps an RS485 transceiver driving the
bus: the board can send but never receive.

Keep the bits that the driver set when autoconfig() finds a UART.
Restore them after the warning check, so they don't trigger it. When
no UART is found, leave the capabilities at 0, as before:
serial8250_do_startup() then sets the defaults of the port type, if
the user sets one later.

Fixes: 5ff33917faca7 ("serial: 8250_dwlib: Implement SW half duplex support")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 4 ++++
 drivers/tty/serial/8250/8250_port.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b43..39d177ed6265f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -93,6 +93,10 @@ enum uart_port_type {
 					 */
 #define UART_CAP_NOTEMT	BIT(18)	/* UART without interrupt on TEMT available */
 
+/* Set by the driver: autoconfig() keeps them */
+#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
+				 UART_CAP_MINI | UART_CAP_NOTEMT)
+
 #define UART_BUG_QUOT	BIT(0)	/* UART has buggy quot LSB */
 #define UART_BUG_TXEN	BIT(1)	/* UART has buggy TX IIR status */
 #define UART_BUG_NOMSR	BIT(2)	/* UART has buggy MSR status bits (Au1x00) */
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90b..308731e4df353 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1080,6 +1080,7 @@ static void autoconfig(struct uart_8250_port *up)
 	struct uart_port *port = &up->port;
 	unsigned long flags;
 	unsigned int old_capabilities;
+	unsigned int driver_caps;
 
 	if (!port->iobase && !port->mapbase && !port->membase)
 		return;
@@ -1092,6 +1093,7 @@ static void autoconfig(struct uart_8250_port *up)
 	 */
 	uart_port_lock_irqsave(port, &flags);
 
+	driver_caps = up->capabilities & UART_CAP_DRIVER_MASK;
 	up->capabilities = 0;
 	up->bugs = 0;
 
@@ -1215,6 +1217,9 @@ static void autoconfig(struct uart_8250_port *up)
 		dev_warn(port->dev, "detected caps %08x should be %08x\n",
 			 old_capabilities, up->capabilities);
 	}
+
+	if (port->type != PORT_UNKNOWN)
+		up->capabilities |= driver_caps;
 }
 
 static void autoconfig_irq(struct uart_8250_port *up)
-- 
2.53.0


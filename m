Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743271;
	b=Vz5cE8VtOPjsKZPPhz8uNn0KMkJy8Cwp3HhwoXTACCcpfzG+sWbLYZYMaRcMDSQqCTT1
	 s2UmriMsiVTMyyv4207ZyWtr49GJK/WsekyoLZEkt+h5KGrAvzwkDKCoYjjiKVkku4tb+
	 ONlGQvKB7P09ACeA1H2eCMPjFThQ1Ibne8ZXVAPXWPALVfaUOwMulkoe0XmJVc/d0lJsr
	 Vhu43WWlI1uwIG/C2BJj1CCA5kos6UC+i2r8HLUgOEiRwGqa0wx19jC4hBNfoCiW2qICi
	 5RV1XBuU7XyFzorQ8UjGePKQaF1VW8h98fPzhooHsSM7Pn80CnIBMvX68ZcWE/Of9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2/KkURVY3cns48Ppn7EkuAoCw8FbHoG6E1BTA91BPTo=;
	b=bU6l6AnXsdbwkmqiL8dHcEUI1849UrfE51B5X6XsXjXWuW8h9H7pUJrr5ZQi/rytuMSj
	 pSGlnlgevYtei31Z7jszvMkrACZoqpmoL1i+FZ1pLnih6M1ZRMjYCDq4e95n9rO8prAsu
	 K6/wfzYiDavaD5NrrPEcWqzfufcDXKfxhSSU6hqUMZERITMXbUansAGGIGTuTmixZDViu
	 nEgD2Gra36fiyL2x5tHo3bjNVDTfDScyO6vodew8OYQIz7SAy3TWWHc7ljyi8iRt58e7M
	 Wb8o9RIZlINFYcwFVcFI97PSTnd24uXICMyJoJftk1tiPCsPCTU8GCn4cvC6uyiIwIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USKS+iwn;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E0F606A680
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E0F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USKS+iwn
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so7218475e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 07:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743269; x=1797348069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/KkURVY3cns48Ppn7EkuAoCw8FbHoG6E1BTA91BPTo=;
        b=USKS+iwnYczf782LLUEOi9q7T5HfgFIw6V8rcjQ9CJ2T3bVfRjjxUrMPFdEFHhqKUI
         K0UfqkVZ0NJZPo0Y49lZnaew7W8hiE2o7b/5en+JoH6rvoWuSoL55JtbF3Si1RaTPLCd
         7edE2d8auZW3NGHPANyvremYUUaT8b6gjYWvIvAuhJKaIaFcf9e6ZrnpNBddc0bospwd
         K+78ekVxoNfbYZ/KeryUmMoqeHTvj6t8oQjcM4MsFf2swCcPFPYA2PCYeWA/iZJ7Mau8
         zM7Hw0brJ+UYNhVLMo1vEwlEpnJOyPhMNMRDv+5niqBY2FN5Yn7ipU+xopJrjRjxH686
         M8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743269; x=1797348069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/KkURVY3cns48Ppn7EkuAoCw8FbHoG6E1BTA91BPTo=;
        b=2WI9A0Ag1NFhd+IC0xW2MHtXsbCHO2+TERB8a3a8UeiYS2FvFkv4QrTtqKp0ngRwkw
         Fs0vsfuTRo0nqv5q9N1zsLscluiOhCIhmMon3fBvyhzoE5BvINpiAaqE0jj74HP62t9I
         gwF+/GaDDs2D8R/WJt5Asgf7UmW9qJjLEXyZhsN8SQ1snXsk+Ias9jooFYACfLzeH9fK
         xZK460g8dZFJIxNXN6isNWf28J8wa+9AvAWJzAeSxj8NR22oVemMEaDO2OosAQJbUSME
         MK0vIGJERuyBAPFnVzMb5vlGXz0ehPGxPm6OQiFmtrusRAftO+B3nN3ErduM8duKONFy
         zDDA==
X-Forwarded-Encrypted: i=1; AL+hErEWM9NySNSZKuwcKkqcHog8BXWitS6xAe+Vq9yxK07+wM0onhlY0Ow1UVafwGURK7kgcZSGMXo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uj9FK5qZasbHsSraOln2vJ2PXrUHO++7brD3wOkMVOobphUoK
	xKGT0TD/EV9u8kaSSX+B0eSVal215wbMNq0wknSIaYp67GZmca/r3W2B
X-Gm-Gg: AZFdTZcnhkn53zXRQeiEXp3Ouq2u5uBCB0c89t692KEqpJ6KOL5EmMBEXQT2rykGwXD
	OH6IuPfgBAdqJGM4c8VulHU/JQCq4BsOz/XWSMDjglMdf9sJE+ElaA2LSMYyFaXF/YxdVuLFssh
	OQCJ74p8gLBFaic2X0zTkHzu/R1CxZouvEHXcSKQiYd2rc8uZVyrMvF2wyWR2gR/KNXSc7izUeH
	QXGzCawIEb6vmTCGh28cPmkT1guWDXNADd3vlKqYo+UdNicZqtKm37NV5xDxxu3VXi7oki0GAEl
	bq1/whbGvDSRFSvcY/sSmXsCfJoXc0wlYiufa9SYhopwO7xDuGlTWPO0odxgVu6Z2sRgC076gdi
	DSxKvPgrRu8WWrSz2vXxcsFDrvZTlLSYD4S7FyQsq/ZwPVqoy+EpHj6ZFIyj1lfBHckOHvZr27U
	AYMJvIR6XYh4BDwGasz/mDtlNODgHUx5jx67bEU3wzQAJdj6g709sYo/BHCIm+4RcOu3wNKL2n2
	L2CafW6WSdyh34nKIztZ1eK9pQ+7ktvVUG+uF8rm0ZPhW1bXy09h7tFtvMC6z/24E6B9ejyuP0f
	6oL67xsAoyyzAmuIalfX+77Nn+V8gYRr75memP9fhihW5aME6bhjiqvt1vSm9ZSK6cERPRJ8xOI
	fBPlUkd1mzmL1uKDBN4EfOJaJRTMeatZXAU0bkaazAvmERKR+jj1Ab/7o6SOOOLqEqP9ynyHfrv
	uL4QE=
X-Received: by 2002:a05:600c:4595:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbeb6ec489mr273866945e9.4.1796743268690;
        Tue, 08 Dec 2026 07:21:08 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm78381735e9.8.2026.12.08.07.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:08 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: [PATCH v4] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue,  8 Dec 2026 16:20:59 +0100
Message-Id: <20261208152059.1280771-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 0c11b88883db ("tty: 8250_of: Use software emulated RS485
direction control"), 8250_of uses the software RS485 emulation (em485).
At the end of a transmission, em485 releases the direction line only
once the transmitter is empty (TEMT). A 16550 has no interrupt on TEMT,
so when the last THRE interrupt comes before the shift register is
empty, __stop_tx() returns and nothing releases the direction line
later: it stays asserted and the board cannot receive the answer from
the other RS485 node.

8250_dw solves the same problem by setting UART_CAP_NOTEMT, which makes
__stop_tx() release the line one frame time later instead. Do the same
in 8250_of, from its rs485_config callback: it runs with the port lock
held, each time RS485 is enabled, including from uart_configure_port()
before the port is published when RS485 is enabled at boot. The
capabilities of the port type are already set at that point, so
UART_CAP_FIFO is kept.

UART_CAP_NOTEMT is only used by the em485 stop path, so ports without
RS485 are not affected.

Tested on a QCA9531 board (ns16550a UART, no fifo-size property) with a
CA-IS2092A RS485 transceiver whose DE/RE pins are driven by a GPIO
(rts-gpios, linux,rs485-enabled-at-boot-time) and a Modbus RTU meter.
Without this patch the GPIO stays high after the first transmission and
no answer is received. With it, the GPIO goes low after each
transmission, the answers are received, and rx_trig_bytes still shows
the FIFO trigger level.

The problem was analysed and this patch written with the help of an AI
coding assistant (Claude, Anthropic); the tests were run on hardware.

Fixes: 0c11b88883db ("tty: 8250_of: Use software emulated RS485 direction control")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
v3: https://lore.kernel.org/r/20261207155924.1192573-1-nithibert@gmail.com
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

v4:
- Set UART_CAP_NOTEMT from the rs485_config callback, with the port
  lock held and before the port is published, instead of after
  serial8250_register_8250_port(), which raced with the live port
  (reported by the Sashiko review).
- TIOCSERCONFIG still resets the capabilities, as it already does for
  UART_CAP_FIFO and UART_CAP_AFE set from the device tree; enabling
  RS485 again with TIOCSRS485 restores UART_CAP_NOTEMT.

v3:
- Set UART_CAP_NOTEMT after serial8250_register_8250_port(), so that
  UART_CAP_FIFO from the port type defaults is kept on ports without a
  fifo-size property (reported by the Sashiko review).
- Set it for all ports, not only with rts-gpios: em485 also drives the
  native RTS signal (reported by the Sashiko review).

v2:
- Rewrite the commit message.
- Drop the code comment.
- Put Signed-off-by last.

 drivers/tty/serial/8250/8250_of.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index b41ca604083f..cd559a420581 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -116,6 +116,20 @@ static int lpc32xx_handle_irq(struct uart_port *port)
 	return 1;
 }
 
+/*
+ * A 16550 has no interrupt on TEMT: tell em485 to release the RS485
+ * direction one frame time after THRE instead of waiting for TEMT.
+ * Called with the port lock held, also before the port is published.
+ */
+static int of_platform_serial_rs485_config(struct uart_port *port,
+					   struct ktermios *termios,
+					   struct serial_rs485 *rs485)
+{
+	up_to_u8250p(port)->capabilities |= UART_CAP_NOTEMT;
+
+	return serial8250_em485_config(port, termios, rs485);
+}
+
 /*
  * Fill a struct uart_port for a given device node
  */
@@ -207,7 +221,7 @@ static int of_platform_serial_setup(struct platform_device *ofdev,
 		goto err_pmruntime;
 
 	port->type = type;
-	port->rs485_config = serial8250_em485_config;
+	port->rs485_config = of_platform_serial_rs485_config;
 	port->rs485_supported = serial8250_em485_supported;
 	up->rs485_start_tx = serial8250_em485_start_tx;
 	up->rs485_stop_tx = serial8250_em485_stop_tx;

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.34.1


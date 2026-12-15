Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321647;
	b=IAhUSC+VeA9MLko5WyUhWOV77U+/q62xU3KcvKBjzqxbr3f+NJfYR4is3rclEYr6s3v9
	 AR6+06Hwmq+bsjw/u4IFZGDLrIFvooUQDGwqGmlYhjBAi00mSbV1ebTDh8VZirKt9kEaj
	 yVadwHecDHRDN9oW1b3juHXrq3nNWeIVK5+Z73bDjkOGiuuUwiFS8mP+9Xu0/cj7gh6Yx
	 dy/Ksn1fwHSreDsILZh4rhv6vtz0VARysXAof8KBPxLdILiHkc2pNuOZDex9VmF8IZx/I
	 +drtte5hvD8ENsLsEMIqSnFTr5GJznCGEBPZgdXTElRbsILVLIn1d5n1yhOlSCX+16w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zA/83JT1LSgQqMK6uPSQkr83mrZXzr0n/5xGsd+G/EY=;
	b=DykyeadKWfdYlZSObknNvJ60eVaMYMNiCVMhyXyNRQja3oPTglKM0+TNnqYkpyZHmCTj
	 9iLM3HtM2DD6idpmI0b6k8epLmIsiB4jhgqRBJXFp6HJ9bEoNHrph30JD1+7Ul2o03Npl
	 /k90E/ZzSH76aARYJSECMEHf+P7oam3JX7IQecBaAxITqeOHDlO4QuwZ8oX561QBBGgvE
	 GwVYb/WSJPE3gc8/u4ZbwBAMdHEMNWwhmPYKn5GbengWmvwpbMt4eMWCZmiIxVS7AS+0+
	 UaXc3EdPhpN21v6IqSAdW+i5eh2d8gvQaJ57cum5TfyoDovnEyaOYTVYs23zLrGU89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZ5a72di;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ABB606A68C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ABB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZ5a72di
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70059e4dab6so250789eaf.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321646; x=1797926446; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA/83JT1LSgQqMK6uPSQkr83mrZXzr0n/5xGsd+G/EY=;
        b=XZ5a72dihYOmFGPw5ARNiq1Ux/VO09zxFgeHSmGFgc2ji/GgKKUyt4kLOFIj3YggdL
         8FwSdd3AAVBKk79MWvEJxEC2TP2QRzMicNSZYUGYprHR2uFVfEjsLJGklv/Bt9hc1L+Q
         +Ffvy6bu9TJZgaBzX2Z6Y/6ah3iDQrfP8Bo3eQosH7mcGlsqhDlKUS2QmhWV8j2u85e0
         KUjzZxjem/yJXcqvkZB19QvMVGeE7AE7g6UNtULEg0LelyBU9lWvTTvrTjuVjzb7tnQr
         4OH86tXfOpj8aE1FBvsQZZZEPGtZq8IeNUoMNZypMPhy2zAtZA8peSMpVGuTbqnEQXL6
         gExQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321646; x=1797926446;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zA/83JT1LSgQqMK6uPSQkr83mrZXzr0n/5xGsd+G/EY=;
        b=aQO5oXUbfkMWPC+kcpRjl11jZ4CJssC3hQ2Tc8Bo17c6vNUM5JgmUkXHohQ0ZBccfj
         c5iypBdaiOSKPKxknN6gI7yW1z8fYblK5vwDqgrbzbEJraJ3TCzcL/jjApePbHgFccnZ
         1D9XB8h3KralS34QdifLMmTBeCXVsjGsP395vuANy6j39OYXzW7N4Y/Wl5TCnGs+Vcnl
         K68z2sfDbTlYIzM6wkfRhGk5W/9C0y1TnbdtBjoEatKK2E8yzxSDm1Au8oui/soqomPM
         hNwgJmjZMqTP3ZDXrRRQtXfDZ6yHUSGTwnECQ+5mww0gYm3kKoHgCLg0nZ4h2jwrMw5R
         NKjA==
X-Forwarded-Encrypted: i=1; AL+hErG7Gd+69purpmXFlOHVSXJ7euDEOP20MzCJrOdni6ctJwiPKXmwc/2FAjY2P21WKktI4bprIw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GXG+WosxkZKc54h3YQsD4iV54GoO2pvbP6AKNjJHw46F7Nf4T
	QkbIMBlPNxGQVFHcCS9z75fwE5VNgLjwzABePqIS4/lkkVVfsHdVYtuj
X-Gm-Gg: AZFdTZeCkCZyxewn+BbIwBsQXb1kSYpOp5NxlLPF34Z3c33dVQwkj0+7vJcKUkbpCxF
	QO52K+2bxBh7+weDi9Fu7ZEg9GoxKfCKmAEls1OWpSwbAhSKllvtBnCeH9xYw8ylNoLUM93I+ET
	fqQJAEkfx3qJoXfcjeRZ5t9vd7OAXxzVoj6Kbe/4QFFFuuipn0yrQnP4vOv5xY1krSmFOc6tBEA
	6OWsSj+JpDxJ//gwKutPgzsMCoGRdptycxYofYA+CHQOubw4zGcz+PCJFlTOhtOaMVBA7CNNSM+
	FlrogLZU+w1gj858Qo2zq/1Kx0YU/PSraTBzu+2RQMl5Tt0pfYEkzwOZPsTKNgQeFf2aV+4W1KE
	M4lM3fCk60jd3oBxyC8WD9ac68EYSvk2+rIDZeLb8rGQjhmAiq+NI+ikTH88QQYm8iHztcSNaFJ
	xIx0Ic9YwePg0nycyqVGELbLM+vk0OJRjrK9rKIiNm7eJAKVSQmS0L5RN5gNTsH8u4cOHpWNxXM
	ty1bNjkXy23DI5JhG/gHnbMYUNCYS0YXOmjjfqCCSpP+GLS2tLF2TglU0lxS2VrbEXyk2lDOJth
	5fZXz+AhuoS/3o+7NriFsxIHY3nAMvsZRluLrRhgvaT1E9fLzse+AoBw2jszUu/vX2D0G5grEiO
	B2VymLoPccMPDGfJ2zPwb509bSOpJxPlzpzHf34fs5JE+XrNRKllqLoVSlGfw3zuVEWj1vMq7XF
	M+J2R60cioieQrHDf3vrZ14RJLNSb5U+NlZrDvwsgXAZ+6hzeSH21Q+mTZyEN906UkFQYaY4NXj
	LtR
X-Received: by 2002:a05:6820:1391:b0:71a:cdb1:2f9 with SMTP id 006d021491bc7-71dfa1f0182mr1043803eaf.67.1797321646388;
        Tue, 15 Dec 2026 00:00:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:28 -0700
Subject: [PATCH 03/16] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-3-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yu-Chi Liang <leo.liang@sifive.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

On DesignWare UARTs with a fractional divisor, changing the baud rate
while the UART is busy can write divisor bytes to TX and IER instead
of DLL and DLH if the LCR write fails to set DLAB.

dw8250_setup_port() replaces the platform divisor setter when it finds
a fractional divisor latch. The library setter writes DLF before trying
to set DLAB and writes both integer bytes without checking that the
register bank has switched.

Check DLAB before writing any part of the divisor. On fractional ports,
try to set DLAB without forcing the UART idle. Forcing idle on every
update would flush receive data and interrupt DMA even when the UART
accepts the write.

If the write fails, keep the UART in loopback for the whole retry,
including the return to the normal register bank. Keep the original
idle sequence on integer-only ports. On the fractional fast path let
the caller restore LCR so a rejected restore triggers only one BUSY
recovery.

Atomic console restore can run under console ownership with interrupts
temporarily masked in hardware. Save the live interrupt enables while
draining the UART and restore them in loopback before changing banks.
If DLAB is already set, leave the mask alone: the same offset selects
the high divisor byte.

Keep the fractional divisor calculation in dwlib. Share the DLF write
and its capability check with the platform setter.

Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
Cc: stable@vger.kernel.org
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Tested-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 98 ++++++++++++++++++++++++------------
 drivers/tty/serial/8250/8250_dwlib.c | 13 ++++-
 drivers/tty/serial/8250/8250_dwlib.h |  1 +
 3 files changed, 80 insertions(+), 32 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..b4ed52965bd3 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -78,7 +78,7 @@ struct dw8250_data {
 
 	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
-	unsigned int		in_idle:1;
+	unsigned int		skip_lcr_retry:1;
 
 	u8			no_int_count;
 };
@@ -112,13 +112,12 @@ static void dw8250_idle_exit(struct uart_port *p)
 	if (up->capabilities & UART_CAP_FIFO)
 		serial_port_out(p, UART_FCR, up->fcr);
 	serial_port_out(p, UART_MCR, up->mcr);
-	serial_port_out(p, UART_IER, up->ier);
 
 	/* DMA Rx is restarted by IRQ handler as needed. */
 	if (up->dma)
 		serial8250_tx_dma_resume(up);
 
-	d->in_idle = 0;
+	d->skip_lcr_retry = 0;
 }
 
 /*
@@ -126,25 +125,34 @@ static void dw8250_idle_exit(struct uart_port *p)
  * !uart_16550_compatible, the writes to LCR, DLL, and DLH fail while
  * BUSY is asserted.
  *
- * Context: port's lock must be held
+ * Context: port lock held or console owned for atomic console restore
  */
 static int dw8250_idle_enter(struct uart_port *p)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int ier = 0;
 	int retries;
 	u32 lsr;
 
-	lockdep_assert_held_once(&p->lock);
-
 	if (d->uart_16550_compatible)
 		return 0;
 
-	d->in_idle = 1;
+	/* Atomic console restore relies on console ownership instead. */
+	if (!uart_console(p))
+		lockdep_assert_held_once(&p->lock);
+
+	d->skip_lcr_retry = 1;
 
-	/* Prevent triggering interrupt from RBR filling */
-	serial_port_out(p, UART_IER, 0);
+	/*
+	 * Mask interrupts while draining the UART. The console may have
+	 * masked them already, and with DLAB set this offset selects DLH.
+	 */
+	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB)) {
+		ier = serial_port_in(p, UART_IER);
+		serial_port_out(p, UART_IER, 0);
+	}
 
 	if (up->dma) {
 		serial8250_rx_dma_flush(up);
@@ -178,6 +186,10 @@ static int dw8250_idle_enter(struct uart_port *p)
 		up->lsr_saved_flags = 0;
 	}
 
+	/* Restore the live mask in loopback, before changing register banks. */
+	if (ier)
+		serial_port_out(p, UART_IER, ier);
+
 	/* Now guaranteed to have BUSY deasserted? Just sanity check */
 	if (serial_port_in(p, usr_reg) & DW_UART_USR_BUSY) {
 		dw8250_idle_exit(p);
@@ -187,40 +199,61 @@ static int dw8250_idle_enter(struct uart_port *p)
 	return 0;
 }
 
-static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
-			       unsigned int quot, unsigned int quot_frac)
+static bool dw8250_set_dlab(struct uart_port *p)
 {
 	struct uart_8250_port *up = up_to_u8250p(p);
-	int ret;
-
-	ret = dw8250_idle_enter(p);
-	if (ret < 0)
-		return;
 
 	serial_port_out(p, UART_LCR, up->lcr | UART_LCR_DLAB);
-	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
-		goto idle_failed;
+	return serial_port_in(p, UART_LCR) & UART_LCR_DLAB;
+}
 
+static void dw8250_write_divisor(struct uart_port *p, unsigned int quot, unsigned int quot_frac)
+{
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial_dl_write(up, quot);
-	serial_port_out(p, UART_LCR, up->lcr);
+}
+
+static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
+			       unsigned int quot, unsigned int quot_frac)
+{
+	if (dw8250_idle_enter(p) < 0)
+		return;
 
-idle_failed:
+	if (dw8250_set_dlab(p)) {
+		dw8250_write_divisor(p, quot, quot_frac);
+		serial_port_out(p, UART_LCR, up_to_u8250p(p)->lcr);
+	}
 	dw8250_idle_exit(p);
 }
 
-/*
- * This function is being called as part of the uart_port::serial_out()
- * routine. Hence, special care must be taken when serial_port_out() or
- * serial_out() against the modified registers here, i.e. LCR (d->in_idle is
- * used to break recursion loop).
- */
+static void dw8250_try_set_divisor(struct uart_port *p, unsigned int baud,
+				   unsigned int quot, unsigned int quot_frac)
+{
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	bool latched;
+
+	/* Retry the whole update in loopback if the UART rejects DLAB. */
+	d->skip_lcr_retry = 1;
+	latched = dw8250_set_dlab(p);
+	d->skip_lcr_retry = 0;
+
+	/* On success the caller restores LCR, as for the dwlib setter. */
+	if (latched)
+		dw8250_write_divisor(p, quot, quot_frac);
+	else
+		dw8250_set_divisor(p, baud, quot, quot_frac);
+}
+
+/* Called from serial_out(). Do not recurse when retrying an LCR write. */
 static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	u32 lcr;
 	int ret;
 
-	if (offset != UART_LCR || d->uart_16550_compatible)
+	if (offset != UART_LCR || d->uart_16550_compatible || d->skip_lcr_retry)
 		return;
 
 	lcr = serial_port_in(p, UART_LCR);
@@ -229,9 +262,6 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 	if ((value & ~UART_LCR_SPAR) == (lcr & ~UART_LCR_SPAR))
 		return;
 
-	if (d->in_idle)
-		goto write_err;
-
 	ret = dw8250_idle_enter(p);
 	if (ret < 0)
 		goto write_err;
@@ -651,7 +681,6 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	p->set_ldisc	= dw8250_set_ldisc;
 	p->set_termios	= dw8250_set_termios;
-	p->set_divisor	= dw8250_set_divisor;
 
 	data = devm_kzalloc_obj(dev, *data);
 	if (!data)
@@ -768,6 +797,13 @@ static int dw8250_probe(struct platform_device *pdev)
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
 
+	/*
+	 * Try DLAB first on ports where dwlib installed a fractional
+	 * setter. Forcing idle on every write would discard pending RX.
+	 * Integer-only ports retain their unconditional idle sequence.
+	 */
+	p->set_divisor = p->set_divisor ? dw8250_try_set_divisor : dw8250_set_divisor;
+
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {
 		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 9bb02a4ab11f..d10282a667a5 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -36,10 +36,21 @@ static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
 	return quot;
 }
 
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	if (!pd->dlf_size)
+		return;
+
+	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+}
+EXPORT_SYMBOL_GPL(dw8250_set_divisor_dlf);
+
 static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 			       unsigned int quot, unsigned int quot_frac)
 {
-	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial8250_do_set_divisor(p, baud, quot);
 }
 
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 39fcb1b323ad..ec3043cad899 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -97,6 +97,7 @@ struct dw8250_port_data {
 	int		srbr;
 };
 
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
 void dw8250_setup_port(struct uart_port *p);
 

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377525;
	b=q/wXqMTjz4axWUk8sRUhcZjIdrsKEtMwnfokLYdsn7Ogh9D1nHAA87SrTax563Ckdfsr
	 I/wlDbDgDuW2IjcAaKGolfGWfCjvVjxvPfeH8hbKnO65y8Zu6ia3Tm0y+7nqHJhG8QpEH
	 cJ8oflrfuBQvcVEGiClTx3N26OAilqL9yQhFd+lnkxeDfwn/e1Qoj0eQPLp0nPqT2NKdg
	 vTQIFQBjBhwqSlCWYk7aREw4Fa4lqxoInnkHna/7EV27MVEZIrlqQeZoqWq3/i6tRQCLQ
	 tD7zxQ8ISxGf8ApKLOhnlnJhhICCbcItTmxwp+Sf1G335CPI6zh1TqV2JojDUVbmPhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bvpDNAz0xzml6T/ZzNdXw3vNCQAxj9oLSslhWBbnorU=;
	b=G1uwlBWQXs7UEOgV5jie53uWsr7sCRR2RAJ1nuvNhK+MGo7zZDjDIY9qQao3IZYXIndU
	 x1qDOAb6XD9SxfI6u5RTqHgzimQMC+YusUIdoqAr4XCY30+356b4Sp4Op4Yn8Q3vI+Mh8
	 OAsLSd+pJRZn1es0Egi3VSC/dJAszhNELa/kDhqiyxoTxKfX3Z6MZ+OxsShBnaDjFSpxA
	 7yRO7RUeIGOeJ6CV6bTSr/ye8TPd5FkXMVAlss41kTswYwBY+Lx2/sqSdk37s9Vo1avKS
	 mZVHObqWvjOyofuUO7IQyLbuWKmdAcwvPrsCSajsYSVMRTuy1EkVthBOAjH/gSXvpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7eh1Kgr;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99EB606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7eh1Kgr
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6ddef424972so564809eaf.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 01:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377524; x=1796982324; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bvpDNAz0xzml6T/ZzNdXw3vNCQAxj9oLSslhWBbnorU=;
        b=P7eh1Kgrgn8e5QhdD8C4wGbzgBWmWSOkv1Qao+JPvPbhD06LEp5xg6YLtmyiThaoJV
         0HpCV94iKgIbzIm2rZly3l7+R8id+92Wcl+EcsTSMUeVxiNTwsnoOw52lISAOIv63AOB
         J94aFN3yzSXkw+DwFHitS88JF2KSx26756dWfXe7NYM9h5HI61rwwDKOGmGLDnOqZvKb
         L6zMHz6eUwtneQT4m98ap16qv+tT6QZW4jID98GAAdtkGOfyGyGI+OKEbLlE7pNrpoxP
         CEmoB8n5hC7AZ2c5Ym2omD5+bBvJFK9kppX4Riscq96DB6JDZcCGc/Ol2hsr6cm0hvB4
         /YLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377524; x=1796982324;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bvpDNAz0xzml6T/ZzNdXw3vNCQAxj9oLSslhWBbnorU=;
        b=uiz/+7LFfbhlSTd/2nsUoZWoJSh7DQEYSoEFAO1om8dYDkzLPEL3noTOx5p0c2tjjF
         v4I8l5tKP2mD56hdtyREBkFqIKTfCdaPTsoDv+pI3eGOlmG/elibpyOQGx99tmIHbGSG
         d+OOyowC1m+2aOQeXWQsVNC3DzvhDa+VHYC9uKsOY4reuj6SjVysx3am1xJIwukA37PQ
         uKuapm06/uLtL7v6mlTBwMr8Sk5q7OlAZuoJwF/QAaLizOWw1MbyLwnh3yK+v5+NtFPp
         +GrjOh90q7myu7xfuhuTrVMCqdHbk28aRGQXZ0DzKvsNAogJ3V3YGwegLVfqrIvgXlrS
         YV8w==
X-Forwarded-Encrypted: i=1; AL+hErFNTGJ4JKIPvqp00Lb7EFgb83tFBuiWQNi7G0o/szDtLYr651sykZ5hCfkK1k18IoljQhsCv8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TdItl2RIT2tvcje5VrbyoMWuF1G7HZUG9x3tZz+pKHBxkz1eF
	mP52FD+rveI486JLNguB5c+gRboLjr7QdljdIj9VWQ8NCZpmAU0U1d8JMwY61qGHrOA=
X-Gm-Gg: AZFdTZf9qX7OXVTGRxIYGbh68O27Crrpd6KzP9gFdZsWYQ01HiL8wOKJ0g9QhGWfIcm
	xiqpE2/vNCJHq+Zi3cQXex2Aqg4PPfpbnEHyE/UPooAo68M0dUmAJMqB6D6izhfLb0JL8RKzAo8
	1Vb1eWms45WpbtdrcfU6fMDcy9/QnTulc58c3F+hZX7IwXd9Jw66gkqYDrr8zAu2PIxtn555+N1
	qW3O0CLvcvNXR487Yi0CyKzddsZY9T7xsW+7e8YWrjafhjk88pzc5jTQm2nViKqdkPwSvgr3CfN
	RBntuT/ROw2xfbbIPfSIuBJaz9tYmbIsOrC5ugAantGkrXtbMBOBOdWC+pejM/esGuA/pfotouw
	Dsggknmb940SCZS+89SLvtZ6E7Xd77x9ZVPIciEzGt1lk988tjZ5r9ZpHcmR86VdQemCtNs44ZS
	bBgPPMaWZrHEqzbXFeznMM/6H9UfjkXiyCF7d2dOmMD89xSTrj+AYL0nYHmRHo3HCtZJ4CeD38X
	+M7Ii9G6xUhrwIeutLuxUD6HUBl4tXDvoR0c+tWHRRw6Az77T3yOoKUsB/1RlacOO8qIiglzYXo
	M4ki5ND+cUe8cqGIR1JhxMOeWgpLT9B3VIBh+0dcqQfb/l23micS792n+6yMgOqS6kx/I5tTrH2
	Jpz2YKEY0hY1pkLHzPTGP9RIEEd/nhIv820En5yLPjn4RIYArCRPomcxmSpEDDB4J+9Zi/AVjIr
	HTqOMPn9Qa4t1jFRq1r1a9ajVRoql2eJ+gQIx0cGS+2y2cmOfjct51dw==
X-Received: by 2002:a05:6820:8918:b0:715:21d1:b81 with SMTP id 006d021491bc7-71bf22c8d53mr776643eaf.80.1796377523819;
        Fri, 04 Dec 2026 01:45:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm1655630a34.11.2026.12.04.01.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:45:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:45:17 -0700
Subject: [PATCH v5] serial: 8250_dw: preserve BUSY-safe fractional divisor
 programming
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
Message-Id: <20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRS27DIBAG4KtYrIsxr9jJqveosgAztmn8SAC7i
 aLcvRBLlZVVKsFiGPgY6b8jD86CR4fsjhws1ttpjIX8yFDdqbEFbE2sESvYjhaMYz/rwQacnqk
 eV0wW2PxgY+PTyeGFYtnQXbUHU0hVocicHTT2+vzi67jW0fiGOiQ33dDKA9ZOjXWXjkK4kbjxC
 NeQ2p31YXK354gLTcw/pomL4kZIZoTWVNPmsx2U7fN6GlCaZmFbULwBsggWnNVKcl5xuX8F+Rb
 cvQHyCJZGG7oXQBtevYJiC5ZvgCKCgpZUqFIClWoLPtYEHFzmmHVYY1kTCA7gkHUhnP2BkNaG/
 ARuhD6fXEvOsya+Hkhvx/lK1ka6Q1oH7alLgeWxzP6COz4ev8OckJZdAgAA
X-Change-ID: 20261023-submit-serial-8250-dw-divisor-v1-5f1689ed05a8
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

dw8250_probe() installs a divisor setter that makes the UART idle and
checks DLAB before writing DLL and DLH. When dw8250_setup_port() detects
fractional-divisor support, it replaces that setter with the library's
callback. The replacement writes DLF and uses serial8250_do_set_divisor(),
bypassing the divisor setter's idle sequence and DLAB readback.

If the LCR update fails to set DLAB, the subsequent divisor writes can
reach TX and IER instead of DLL and DLH.

Expose the library's fractional-divisor calculation and DLF write as
shared helpers. Install the BUSY-safe setter after hardware discovery and
use the shared DLF helper to program the fractional field only after DLAB
has been confirmed, alongside DLL and DLH. Keep fractional-divisor
detection and calculator selection in the library, preserving the core
calculation for integer-only ports. Let the shared DLF setter check for
fractional-divisor support so callers can use it for either kind of port.

Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
Cc: stable@vger.kernel.org
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Rebase on current tty-next for resubmission.
- Add Andy's Reviewed-by.
- Link to v4: https://patch.msgid.link/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com

Changes in v4:
- Leave fractional-divisor calculator selection in dwlib, removing the
  platform driver's DLF capability check and getter assignment.
- Preserve dwlib's existing getter callback through a static wrapper
  around the shared calculator, as requested by Andy.
- Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com

Changes in v3:
- Move the fractional-divisor support check into the shared DLF setter,
  allowing the BUSY-safe platform setter to call it directly, as requested
  by Ilpo.
- Rebase onto current tty-next.
- Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com

Changes in v2:
- Share the fractional-divisor calculation and DLF write through exported
  dwlib helpers, and use them in the platform driver as requested by Andy.
- Select the fractional calculator only when DLF is implemented, preserving
  the existing core calculation for integer-only ports.
- Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com

Changes in DMA cancellation v4:
- Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
  discovery, writing DLF and DLL/DLH only after confirming DLAB.
- Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com
---
 drivers/tty/serial/8250/8250_dw.c    |  5 ++++-
 drivers/tty/serial/8250/8250_dwlib.c | 24 +++++++++++++++++++++---
 drivers/tty/serial/8250/8250_dwlib.h |  2 ++
 3 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..e9bb1df45e33 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -201,6 +201,7 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
 		goto idle_failed;
 
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial_dl_write(up, quot);
 	serial_port_out(p, UART_LCR, up->lcr);
 
@@ -651,7 +652,6 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	p->set_ldisc	= dw8250_set_ldisc;
 	p->set_termios	= dw8250_set_termios;
-	p->set_divisor	= dw8250_set_divisor;
 
 	data = devm_kzalloc_obj(dev, *data);
 	if (!data)
@@ -768,6 +768,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
 
+	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
+	p->set_divisor = dw8250_set_divisor;
+
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {
 		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 9bb02a4ab11f..91b3607b64e6 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -23,8 +23,8 @@
  * we have: div(F) * (16 * baud) = rem
  * so frac = 2^dlf_size * rem / (16 * baud) = (rem << dlf_size) / (16 * baud)
  */
-static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
-				       unsigned int *frac)
+unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud,
+				    unsigned int *frac)
 {
 	unsigned int quot, rem, base_baud = baud * 16;
 	struct dw8250_port_data *d = p->private_data;
@@ -35,11 +35,29 @@ static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
 
 	return quot;
 }
+EXPORT_SYMBOL_GPL(dw8250_get_divisor_dlf);
+
+static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
+				       unsigned int *frac)
+{
+	return dw8250_get_divisor_dlf(p, baud, frac);
+}
+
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
 
 static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 			       unsigned int quot, unsigned int quot_frac)
 {
-	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial8250_do_set_divisor(p, baud, quot);
 }
 
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 39fcb1b323ad..7191cabfb086 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -97,6 +97,8 @@ struct dw8250_port_data {
 	int		srbr;
 };
 
+unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
 void dw8250_setup_port(struct uart_port *p);
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261023-submit-serial-8250-dw-divisor-v1-5f1689ed05a8

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


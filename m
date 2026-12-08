Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689153;
	b=bUSGxmqxUN99rs7GkqFQf09EKBmgFyxxn4JD60TRNit+bdqhxDwOGFelf2mP144YaWtG
	 jSTZgEkb/2mH28iW1GgewXu06s1Y4S/YH2Wi9N+BgME0RnyiYTrB0boqVX8tc8t6loc7w
	 Q386MYKpSU5YI7Eux+bETXlYEd4nl+Kz6soPQy3bvihw+FUaB/2rvGBno7A9gB4/q+Ju3
	 W3Oke9F7fDjeA/eX3WuUhreuSG8VJRENqlzzJg7R8xv6dDLSPOwjHO9y4XiTDlGBBzeiL
	 tPQR/MQjCOD0Rw4fKYuatfaFnWVTZGxJBtGHcEp/MrcxqChi13NwMR7cTJMC4RPdrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BCcLwQvbZvg7k4iMzE4YR0FQoDfvTRASfugW/pb6VR4=;
	b=j3iXemdwiy2NDCw16oqU63J8uVvUdVQ134VaIbvalzQ91ndKXJIYAQD9b3o5w/6dVCGI
	 L741uxSTRrFO2i7El1wey17bATH8ab7YNz7MPg2vkv5D+lnJybN8D/jYYWF1X0pBcwnB3
	 H/7ewsSCxDSVLGXeC58pQCgV8XHAKhg/ImnrlHjg2qMnf+4oMLQjV7vtg7aSy/rP5dE3l
	 VwXagKmyqsAzSGsfQvP8IOAKd5mD3TGjqFcSnaeDRDUcBnJ/Wl4udZhYp1J+VRJ7vS4qN
	 QflYjDS+i1GxSrMREY/L1cMhOjG3BWNXh5nfldL16w+koQMbCFrc1iPTOFAhnyzVe6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUJQmHCa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F212F606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 00:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUJQmHCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F781F0092B;
	Tue,  8 Dec 2026 00:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689152;
	bh=BCcLwQvbZvg7k4iMzE4YR0FQoDfvTRASfugW/pb6VR4=;
	h=From:To:Cc:Subject:Date;
	b=ZUJQmHCaMs8H4mI6gCglSaWa3+/Al/H0XmHnk/Sg0rADcc9Va1iJfLPA2F/jEWicI
	 7cEsnx7H3pfxr/RzcD8WEmJdfvEUU/kp69NDv4zTWrRszsTjsympdzSX6Gm+pWOGxs
	 Zi4o7C8gC4r8iRFPZjql/Z3uZik5AWdpr7yw7BEfNV6Iq620aRW6BEkprqPp5/QzVi
	 7jQvWdp7WMQSRANaqfuWi/56rqwQ0/MUEjkSGS0eOvYgtC6Wuuek4eM+u0TLfQddgZ
	 0HX5cJvJ/SRgcyI/e6MMDBVdMPxuQ7+Wd0NZQFEoy3x1D+mN4ydO/TJMlj7VPoXm8G
	 lvuG0iN0EwDxQ==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 7.3] serial: 8250: Make uart_match_port() a 8250 specific function
Date: Mon,  7 Dec 2026 17:17:56 -0700
Message-ID: <20261208001755.2636890-2-nathan@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>

commit a0ffa28e874683cea74518936634155e89c27762 upstream.

The 8250 driver conglomerate is the only user of uart_match_port() and
in fact it already is 8250 specific as it uses hub6_match_port() which
is defined in drivers/tty/serial/8250/8250_hub6.c unless the dummy
implementation is in use.

Acked-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
Link: https://patch.msgid.link/be86d77ed317b0e77249c9a2f4d68780c1f60f90.1786697789.git.u.kleine-koenig@baylibre.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
I see the following error after the backport of upstream commit
c526404a4a92 ("serial: 8250: Fix corner case for port matching") to 7.3
and 6.18 when building ARCH=i386, as the built-in serial_core.c refers
to hub6_match_port() in the modular 8250 driver.

  i386-linux-ld: drivers/tty/serial/serial_core.o: in function `uart_match_port':
  serial_core.c:(.text+0xace): undefined reference to `hub6_match_port'

This commit from the same series upstream resolves it for me.
---
 Documentation/driver-api/serial/driver.rst |  2 +-
 drivers/tty/serial/8250/8250_core.c        | 27 +++++++++++++++++++++-
 drivers/tty/serial/serial_core.c           | 27 ----------------------
 include/linux/serial_core.h                |  2 --
 4 files changed, 27 insertions(+), 31 deletions(-)

diff --git a/Documentation/driver-api/serial/driver.rst b/Documentation/driver-api/serial/driver.rst
index c1db6a1a67c4..975b0ba53e98 100644
--- a/Documentation/driver-api/serial/driver.rst
+++ b/Documentation/driver-api/serial/driver.rst
@@ -70,7 +70,7 @@ Other functions
 
 .. kernel-doc:: drivers/tty/serial/serial_core.c
    :identifiers: uart_update_timeout uart_get_baud_rate uart_get_divisor
-           uart_match_port uart_write_wakeup uart_register_driver
+           uart_write_wakeup uart_register_driver
            uart_unregister_driver uart_suspend_port uart_resume_port
            uart_add_one_port uart_remove_one_port uart_console_write
            uart_parse_earlycon uart_parse_options uart_set_options
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index b875d394796f..d8199c583830 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -673,6 +673,31 @@ EXPORT_SYMBOL(serial8250_resume_port);
  */
 static DEFINE_MUTEX(serial_mutex);
 
+/**
+ * serial8250_match_port - are the two ports equivalent?
+ * @port1: first port
+ * @port2: second port
+ *
+ * This utility function can be used to determine whether two uart_port
+ * structures describe the same port.
+ */
+static bool serial8250_match_port(const struct uart_port *port1,
+				  const struct uart_port *port2)
+{
+	if (port1->iotype != port2->iotype)
+		return false;
+	else if (port1->iotype == UPIO_PORT)
+		return port1->iobase == port2->iobase;
+	else if (port1->iotype == UPIO_HUB6)
+		return hub6_match_port(port1, port2);
+	else if (uart_iotype_mmio(port1->iotype))
+		return port1->mapbase == port2->mapbase;
+	else if (port1->iotype == UPIO_BUS)
+		return true;
+	else
+		return false;
+}
+
 static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_port *port)
 {
 	int i;
@@ -681,7 +706,7 @@ static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_
 	 * First, find a port entry which matches.
 	 */
 	for (i = 0; i < nr_uarts; i++)
-		if (uart_match_port(&serial8250_ports[i].port, port))
+		if (serial8250_match_port(&serial8250_ports[i].port, port))
 			return &serial8250_ports[i];
 
 	/* try line number first if still available */
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index c379686186d8..d13812e795cb 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -33,7 +33,6 @@
 #include <linux/uaccess.h>
 
 #include "serial_base.h"
-#include "8250/8250.h" /* For hub6_match_port() */
 
 /*
  * This is used to lock changes in serial line configuration.
@@ -3273,32 +3272,6 @@ static void serial_core_remove_one_port(struct uart_driver *drv,
 	state->uart_port = NULL;
 }
 
-/**
- * uart_match_port - are the two ports equivalent?
- * @port1: first port
- * @port2: second port
- *
- * This utility function can be used to determine whether two uart_port
- * structures describe the same port.
- */
-bool uart_match_port(const struct uart_port *port1,
-		const struct uart_port *port2)
-{
-	if (port1->iotype != port2->iotype)
-		return false;
-	else if (port1->iotype == UPIO_PORT)
-		return port1->iobase == port2->iobase;
-	else if (port1->iotype == UPIO_HUB6)
-		return hub6_match_port(port1, port2);
-	else if (uart_iotype_mmio(port1->iotype))
-		return port1->mapbase == port2->mapbase;
-	else if (port1->iotype == UPIO_BUS)
-		return true;
-	else
-		return false;
-}
-EXPORT_SYMBOL(uart_match_port);
-
 static struct serial_ctrl_device *
 serial_core_get_ctrl_dev(struct serial_port_device *port_dev)
 {
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 904760876ca8..4eeb8253752a 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -1140,8 +1140,6 @@ int uart_add_one_port(struct uart_driver *reg, struct uart_port *port);
 void uart_remove_one_port(struct uart_driver *reg, struct uart_port *port);
 int uart_read_port_properties(struct uart_port *port);
 int uart_read_and_validate_port_properties(struct uart_port *port);
-bool uart_match_port(const struct uart_port *port1,
-		const struct uart_port *port2);
 
 /*
  * Power Management

base-commit: 5c986616994475d0e5f56f22dfddd2fadcd2c07b
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689264;
	b=mp3LB9wUTMrO4yYeOIzRo/x6nbitTS1iq/qVN54hE+KHgSJAGgkJiQFEj3xfqr8lsgJP
	 92lkOeQbiGkHCZFnJJj2kgaAgsDfh2IwJlql3NXgpMQWHi6Ohp7pQ6eEX/kZB2z5qwalM
	 PmAna4NTdLCt6HYttC0NB0AXv6BnQsqJ/N0lyGGF5MBa0fNRAITaUFukOurUwuohRvwrf
	 /UtZ1XirL+X40s6I3I95+NxvaXSqFPz/iNv4A2MTlPKEDeGWTW3hxXvvBw/LxK2QuRDuB
	 ghSekWniSuGWiwPkIwz/c/Jvk4W2rSO6LM3jRsy1zTYudjfaaNsRf0tPUU4AFsz3HqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qb31jFEJqM42IeVCps2E1HtpLdOgYiKQeKzpUV3+Wp4=;
	b=ewIv7FnL2N47InhKXwOCvMffOPJB4FlvmSqPZP6cnCiGXra3UjyRbb+W2UBNteMCirTK
	 KNvqANvQ2xmNnoy7jLuJe4vp9xMumEvjUSDc6FtMCJMFRerINcJ82GWQIx1T8a/G0okou
	 YZaEgZX8MGjry5C/oq+O73s2Fdv6wQfZZsnzBD/plVik7NToP9HvOtfPzOVPvsNyhhEvS
	 NmkuK/PRI7ZdiRgtG413+ioFsZ0+AkuL2N17vqBPC/0qzXBg2fjZH2Bi1jYyOz3QLYx+/
	 IY4bv2vie90mx0IW3DTlHOFSWUXexGo7MnWR9A1A7AdF1GIBSLQ8DG/2YRGAaGkPjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCtr01tM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC7F606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 00:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCtr01tM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D691F0092B;
	Tue,  8 Dec 2026 00:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689264;
	bh=Qb31jFEJqM42IeVCps2E1HtpLdOgYiKQeKzpUV3+Wp4=;
	h=From:To:Cc:Subject:Date;
	b=iCtr01tMipEuaGW2PWFiz6L6lQ39i0g3lvGwF6WrLaTj5W3xOn5mBXI/alrwfrixo
	 kVo1SNUspwck8ZjLrmJRxdCHW0LkKatEqz7NK3iG75Vm6vVmfYw48X0rhjQpSB0wq2
	 c85b9Y85RJ0k02nB+bblRoSm5rj2oN0uJqQJh9LdONaiIYYxCdlA9Eb43Q+J0NHp9e
	 ahOR8GgHIoV/y6VQsjcLfIUYYKZB4ObafJG/wtHp2LtiY6vn/lJGdnkpRRwsROUxKp
	 IQQuRQq6nMoxDEHxg8js+Zg8a3j108I6Lz0Nnd7A3/LONULb0aMdxamhbGTvXEAy3u
	 qHVxktw/Tt38Q==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.18] serial: 8250: Make uart_match_port() a 8250 specific function
Date: Mon,  7 Dec 2026 17:20:36 -0700
Message-ID: <20261208002035.2769083-2-nathan@kernel.org>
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
[nathan: Fix conflicts]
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
 drivers/tty/serial/8250/8250_core.c        | 33 +++++++++++++++++++++-
 drivers/tty/serial/serial_core.c           | 33 ----------------------
 include/linux/serial_core.h                |  2 --
 4 files changed, 33 insertions(+), 37 deletions(-)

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
index e8363c8e0f61..71ceb3adce5f 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -626,6 +626,37 @@ EXPORT_SYMBOL(serial8250_resume_port);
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
+
+	switch (port1->iotype) {
+	case UPIO_PORT:
+		return port1->iobase == port2->iobase;
+	case UPIO_HUB6:
+		return hub6_match_port(port1, port2);
+	case UPIO_MEM:
+	case UPIO_MEM16:
+	case UPIO_MEM32:
+	case UPIO_MEM32BE:
+	case UPIO_AU:
+	case UPIO_TSI:
+		return port1->mapbase == port2->mapbase;
+	default:
+		return false;
+	}
+}
+
 static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_port *port)
 {
 	int i;
@@ -634,7 +665,7 @@ static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_
 	 * First, find a port entry which matches.
 	 */
 	for (i = 0; i < nr_uarts; i++)
-		if (uart_match_port(&serial8250_ports[i].port, port))
+		if (serial8250_match_port(&serial8250_ports[i].port, port))
 			return &serial8250_ports[i];
 
 	/* try line number first if still available */
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index ae42a067f20d..bfd03e7c707c 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -33,7 +33,6 @@
 #include <linux/uaccess.h>
 
 #include "serial_base.h"
-#include "8250/8250.h" /* For hub6_match_port() */
 
 /*
  * This is used to lock changes in serial line configuration.
@@ -3249,38 +3248,6 @@ static void serial_core_remove_one_port(struct uart_driver *drv,
 	mutex_unlock(&port->mutex);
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
-
-	switch (port1->iotype) {
-	case UPIO_PORT:
-		return port1->iobase == port2->iobase;
-	case UPIO_HUB6:
-		return hub6_match_port(port1, port2);
-	case UPIO_MEM:
-	case UPIO_MEM16:
-	case UPIO_MEM32:
-	case UPIO_MEM32BE:
-	case UPIO_AU:
-	case UPIO_TSI:
-		return port1->mapbase == port2->mapbase;
-	default:
-		return false;
-	}
-}
-EXPORT_SYMBOL(uart_match_port);
-
 static struct serial_ctrl_device *
 serial_core_get_ctrl_dev(struct serial_port_device *port_dev)
 {
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index bdc214386e4a..f39a8a411273 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -1136,8 +1136,6 @@ int uart_add_one_port(struct uart_driver *reg, struct uart_port *port);
 void uart_remove_one_port(struct uart_driver *reg, struct uart_port *port);
 int uart_read_port_properties(struct uart_port *port);
 int uart_read_and_validate_port_properties(struct uart_port *port);
-bool uart_match_port(const struct uart_port *port1,
-		const struct uart_port *port2);
 
 /*
  * Power Management

base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
-- 
2.56.1


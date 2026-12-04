Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401360;
	b=Me3wRi57vyC63rSREZunH4UZzLvxeF5djs1vLrg4UcFdaf+m/wkvpsR5TyWFPKM4lM3N
	 1RDvfll6/e6ctfaZ9FmvhdULkOT2cwTCyHgAue2zRAMdBmUHRcHpd3KJ8lCdPuAn74OXv
	 W4ZPckljEr/KgKTzyQoFVyORpZ9X1AF+qXYbYErw1p52HgX7raD9IP/YGXW1bzaL7ew6i
	 qLM74n9FghORtO94H6Y8SkG6mL5bMfeW9oY5cwo9MKURr/rHZb21t5Pds/tJAHlX1MrPv
	 YYoafNDZRP70+fCizYs/bXByPzh6xFLR/R6AeqqzQxWvhXsiDBOWsvbvFisw2X/MG8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401360;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yt9EGTC3rXrf0Li4PSlAXSnALq6SxwOWUGCi0f3jbGA=;
	b=fu4bs/sf2RYJDKetX8MYLy+0QxtqFf8n0aOq5koUt9vPLxwNInXnuIyIOf4f06SErSgF
	 pm8soW95oap6PMpdGy+KfYGIn12hDAr2vZqNAf8M3tNMcFyMQFQDbBkfQr131mJjDehsq
	 dsPb27s1/naQWnT3dYe0Xkc+7epb1z7ZbkdbU+cbKVnpsRPPglfTBEXCwKQliXE3gpFP3
	 Nfm9jnmF/VV9ECHmj+tfQlcsKVI0FQAkCaO0hXq/ovknpAiHP1fTyPCnUpBOBSeo5PPH9
	 7SQcG6em0e/xBPNF99oEXbgGcb8zwEEjUBY7v9TZfi1chYu9MXxIc/Q7hVxixbvwA1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C75EE606A335;
	Fri,  4 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75EE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=yt9EGTC3rX
	rf0Li4PSlAXSnALq6SxwOWUGCi0f3jbGA=; b=jqUNHdPCs2Jf92c3RdV9f8mg6K
	chuQ3w7EoefP1QkUc7TsD0v/FrkqUUD4SaFglsttk0ZbHtPFgnkhR/gCkg9Ng+vj
	WiW/cR8gD9zPNZBIVr1ym7sMqMc+M82lKVB6rbWrFLmRjcChddKo9muoPXFEYU/R
	4XpZhiuv/sdZ57L7M=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCmrgHC6BJr4UONAg--.44842S2;
	Sat, 05 Dec 2026 00:22:26 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] USB: serial: mos7840: fix use-after-free in write path
Date: Sat,  5 Dec 2026 00:22:26 +0800
Message-Id: <20261204162226.17678-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkCmrgHC6BJr4UONAg--.44842S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtFWUurW8Xry5Kr18KFyfWFg_yoW7ArWxpa
	98Kw4UtryUJw4UGw1DJFs0vayUKa1rXFW7ur17trZIvr1Sy34Sk3Z7Cr90yF4UZr93Kryf
	Kr1vvrZ09r1UJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UYxBIdaVFxhVjvjDU0xZFpf9x07bIKsbUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0KRwAAs5

The write URB pool is allocated at open() and freed at close(), but the
TTY line discipline can still invoke the driver write() callback after
close() has returned.  tty_release() calls the driver close() before it
cancels the flip-buffer work, so a port that is still processing
received data can flush pending echo characters to the driver and
dereference the freed URBs.

A KASAN slab-use-after-free was observed in mos7840_write() while
reading the transfer buffer of a freed urb, followed by an "urb
submitted while active" warning when the same freed urb was resubmitted.

Give the write URB pool the same lifetime as the port instead: allocate
it at port probe and free it at port removal, after the URBs have been
killed.  This matches how usb-serial core manages its own read and write
URBs and makes the write callback safe against a racing close().

The issue was found by exercising the driver with a virtual USB device
during automated testing.  The change has only been compile tested; no
physical device was available for runtime testing.

Fixes: 0de9a7024e7a ("USB: overhaul of mos7840 driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/mos7840.c | 68 +++++++++++++++++++-----------------
 1 file changed, 35 insertions(+), 33 deletions(-)

diff --git a/drivers/usb/serial/mos7840.c b/drivers/usb/serial/mos7840.c
index ef803e74ab4b..f4eda9bc7b23 100644
--- a/drivers/usb/serial/mos7840.c
+++ b/drivers/usb/serial/mos7840.c
@@ -500,30 +500,12 @@ static int mos7840_open(struct tty_struct *tty, struct usb_serial_port *port)
 	struct moschip_port *mos7840_port = usb_get_serial_port_data(port);
 	struct usb_serial *serial = port->serial;
 	int response;
-	int j;
-	struct urb *urb;
 	__u16 Data;
 	int status;
 
 	usb_clear_halt(serial->dev, port->write_urb->pipe);
 	usb_clear_halt(serial->dev, port->read_urb->pipe);
 
-	/* Initialising the write urb pool */
-	for (j = 0; j < NUM_URBS; ++j) {
-		urb = usb_alloc_urb(0, GFP_KERNEL);
-		mos7840_port->write_urb_pool[j] = urb;
-		if (!urb)
-			continue;
-
-		urb->transfer_buffer = kmalloc(URB_TRANSFER_BUFFER_SIZE,
-								GFP_KERNEL);
-		if (!urb->transfer_buffer) {
-			usb_free_urb(urb);
-			mos7840_port->write_urb_pool[j] = NULL;
-			continue;
-		}
-	}
-
 /*****************************************************************************
  * Initialize MCS7840 -- Write Init values to corresponding Registers
  *
@@ -699,13 +681,6 @@ static int mos7840_open(struct tty_struct *tty, struct usb_serial_port *port)
 
 	return 0;
 err:
-	for (j = 0; j < NUM_URBS; ++j) {
-		urb = mos7840_port->write_urb_pool[j];
-		if (!urb)
-			continue;
-		kfree(urb->transfer_buffer);
-		usb_free_urb(urb);
-	}
 	return status;
 }
 
@@ -751,14 +726,6 @@ static void mos7840_close(struct usb_serial_port *port)
 	for (j = 0; j < NUM_URBS; ++j)
 		usb_kill_urb(mos7840_port->write_urb_pool[j]);
 
-	/* Freeing Write URBs */
-	for (j = 0; j < NUM_URBS; ++j) {
-		if (mos7840_port->write_urb_pool[j]) {
-			kfree(mos7840_port->write_urb_pool[j]->transfer_buffer);
-			usb_free_urb(mos7840_port->write_urb_pool[j]);
-		}
-	}
-
 	usb_kill_urb(mos7840_port->read_urb);
 	mos7840_port->read_urb_busy = false;
 
@@ -1521,7 +1488,9 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 	struct usb_serial *serial = port->serial;
 	unsigned long device_flags = (unsigned long)usb_get_serial_data(serial);
 	struct moschip_port *mos7840_port;
+	struct urb *urb;
 	int status;
+	int j;
 	int pnum;
 	__u16 Data;
 
@@ -1542,6 +1511,19 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 	mos7840_port->port = port;
 	spin_lock_init(&mos7840_port->pool_lock);
 
+	/* Initializing the write urb pool */
+	for (j = 0; j < NUM_URBS; ++j) {
+		urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!urb)
+			goto error;
+		mos7840_port->write_urb_pool[j] = urb;
+
+		urb->transfer_buffer = kmalloc(URB_TRANSFER_BUFFER_SIZE,
+					       GFP_KERNEL);
+		if (!urb->transfer_buffer)
+			goto error;
+	}
+
 	/* minor is not initialised until later by
 	 * usb-serial.c:get_free_serial() and cannot therefore be used
 	 * to index device instances */
@@ -1696,6 +1678,13 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 
 	return 0;
 error:
+	for (j = 0; j < NUM_URBS; ++j) {
+		urb = mos7840_port->write_urb_pool[j];
+		if (!urb)
+			continue;
+		kfree(urb->transfer_buffer);
+		usb_free_urb(urb);
+	}
 	kfree(mos7840_port->led_dr);
 	usb_free_urb(mos7840_port->led_urb);
 	kfree(mos7840_port);
@@ -1706,6 +1695,19 @@ static int mos7840_port_probe(struct usb_serial_port *port)
 static void mos7840_port_remove(struct usb_serial_port *port)
 {
 	struct moschip_port *mos7840_port = usb_get_serial_port_data(port);
+	struct urb *urb;
+	int j;
+
+	for (j = 0; j < NUM_URBS; ++j)
+		usb_kill_urb(mos7840_port->write_urb_pool[j]);
+
+	for (j = 0; j < NUM_URBS; ++j) {
+		urb = mos7840_port->write_urb_pool[j];
+		if (!urb)
+			continue;
+		kfree(urb->transfer_buffer);
+		usb_free_urb(urb);
+	}
 
 	if (mos7840_port->has_led) {
 		/* Turn off LED */
-- 
2.34.1

